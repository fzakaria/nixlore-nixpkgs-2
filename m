From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Fri, 05 Jun 2026 18:13:32 +0000
Message-ID: <195512.c4634256887@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-4634256887
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my cursed stuff from https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-1814318443 , until #506089 gets merged.

```nix
  wrapDiscordBinary = pkgs.writeShellScript "discord" ''
    set -x
    DISCORD_KRISP=$(${pkgs.findutils}/bin/find -L $HOME/.config/discord -name 'discord_krisp.node' | head -n 1)
    DISCORD_KRISP_DIR=$(dirname "$DISCORD_KRISP")
    MODULES_DIR=$(dirname "$DISCORD_KRISP_DIR")

    if [ -L "$DISCORD_KRISP_DIR" ]; then
      mkdir "''${MODULES_DIR}/old"
      chmod 777 -R "''${MODULES_DIR}"
      mv ''${MODULES_DIR}/* "''${MODULES_DIR}/old"
      cp -a -L "''${MODULES_DIR}/old/." "''${MODULES_DIR}/"
      rm -r "''${MODULES_DIR}/old/"
      chmod 777 -R "''${MODULES_DIR}"

      ${discordPatcherBin}/bin/discord-krisp-patcher "$DISCORD_KRISP" +
    fi

    ${pkgs.discord}/bin/discord "$@"
  '';
```

It's not good, it's not pretty, it might delete everything and everyone you know. But that's life. Hoping that your PR gets merged soon'ish @FlameFlag  :)

EDIT: I made an updated version of it, that's even more ugly. Remember to get the `discord-patcher.py` script from previous comments (AND ENSURE IT'S `writePython3` NOT `writePython3Bin`!!).

```nix
  discordPatcher = pkgs.writers.writePython3 "discord-krisp-patcher" {
    libraries = with pkgs.python3Packages; [
      pyelftools
      capstone
    ];
    flakeIgnore = [
      "E265" # from nix-shell shebang
      "E501" # line too long (82 > 79 characters)
      "F403" # ‘from module import *’ used; unable to detect undefined names
      "F405" # name may be undefined, or defined from star imports: module
    ];
  } (builtins.readFile ./discord-patcher.py);

  patchedDiscord = pkgs.discord.overrideAttrs (old: {
    postFixup =
      let
        stageMine = pkgs.writeShellScript "discord-stage-mine" ''
          set -eu
          store_modules="$1"
          modules_dir="''${XDG_CONFIG_HOME:-$HOME/.config}/discord/${old.version}/modules"

          # Mirror upstream's guard: only stage when not already installed.
          if [ -f "$modules_dir/installed.json" ]; then
            exit 0
          fi

          mkdir -p "$modules_dir"
          for m in "$store_modules"/*; do
            dest="$modules_dir/$(basename "$m")"

            if [ -L "$dest" ]; then
              rm "$dest"
            fi

            cp -RL "$m" "$dest"
          done

          chmod -R u+w "$modules_dir"

          # Write installed.json last, so a crash mid-copy doesn't mark us "done".
          echo '${
            builtins.toJSON (lib.mapAttrs (_: mod: { installedVersion = mod; }) old.passthru.moduleVersions)
          }' \
            > "$modules_dir/installed.json"
        '';
      in
      (old.postFixup or "")
      + ''
        ${pkgs.findutils}/bin/find "$out/opt/Discord/modules" \
          -name 'discord_krisp.node' -exec ${discordPatcher} {} \;

        # target Discord, so that we can run BEFORE
        # upstream `stageModules` run. Ie. we wrap the
        # already wrapped discord, which means that
        # we run first, and then the upstream runs.
        # Because we populate `installed.json`, then
        # upstream will not run.
        wrapProgram "$out/opt/Discord/Discord" \
          --run "${stageMine} $out/opt/Discord/modules"
      '';
  });
```
