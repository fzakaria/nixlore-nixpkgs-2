From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-copilot-intellij-agent: init at 1.2.8.2631
Date: Mon, 19 Jun 2023 00:39:18 +0000
Message-ID: <201518.rc1233419678@nixpkgs.nixlore.dev>
In-Reply-To: <201518.rc1233403989@nixpkgs.nixlore.dev>
References: <201518@nixpkgs.nixlore.dev> <201518.rc1233403989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201518#discussion_r1233419678
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-copilot-intellij-agent/default.nix b/pkgs/development/tools/github-copilot-intellij-agent/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    longDescription = ''
> +      The GitHub copilot IntelliJ plugin's native component, patched for Nix(OS) compatibility.
> +      bin/copilot-agent must be symlinked into the plugin directory, replacing the existing binary.
> +
> +      For example:
> +
> +      ```shell
> +      ln -s /run/current-system/sw/bin/copilot-agent ~/.local/share/JetBrains/IntelliJIdea2022.2/github-copilot-intellij/copilot-agent/bin/copilot-agent-linux

Personally, I use Home Manager along with the IDE derivation `version` values.
I think this is too complex for the example, though.
Once #223593 lands this will become easier.

```nix
{
  xdg.dataFile =
    let
      ideDataDirectories = with pkgs;
        with jetbrains; {
          "JetBrains/IntelliJIdea" = idea-ultimate;
          "JetBrains/PyCharm" = pycharm-professional;
          "JetBrains/WebStorm" = webstorm;
          "JetBrains/CLion" = clion;
          "Google/AndroidStudioPreview" = androidStudioPackages.dev;
        };
      copilotAgent = "${github-copilot-intellij-agent}/bin/copilot-agent";
    in
    lib.mapAttrs'
      (name: package:
        lib.nameValuePair "${name}${
    lib.versions.majorMinor (lib.getVersion package)
  }/github-copilot-intellij/copilot-agent/bin/copilot-agent-linux"
          {
            source = copilotAgent;
            force = true;
          })
      ideDataDirectories;
}
```
