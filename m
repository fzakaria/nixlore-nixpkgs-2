From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Tue, 07 Jul 2020 01:16:21 +0000
Message-ID: <90430.rc450558460@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r450558460
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
> @@ -11,26 +16,44 @@ stdenv.mkDerivation rec {
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/byobu-status-detail --prefix PATH : ${vim}/bin/
> +    wrapProgram $out/bin/byobu-ulevel --prefix PATH : ${bc}/bin/
> +    wrapProgram $out/bin/byobu-config --set BYOBU_PYTHON ${pythonEnv}/bin/python
> +    #for i in $out/bin/*; do
> +    #  wrapProgram "$i" --set BYOBU_PYTHON "${pythonEnv}/bin/python" \
> +    #    --prefix PATH : ${binPath}
> +    #done

Byobu can be launched with a specific backend through `byobu-screen` and `byobu-tmux`.
To do so, `byobu` checks whether `$0` ends with `byobu-screen` or `byobu-tmux`, but for some reason `$0` is incorrect even though wrapProgram executes programs with the right `$0`.

If it can help, `byobu-screen` and `byobu-tmux` are both symlinks to `byobu-config`.
When everything is wrapped, `byobu-screen` execs `.byobu-screen-wrapped` which points to `byobu-config` which is itself a wrapper for `.byobu-config-wrapped`.
When reading `$0`, `.byobu-config-wrapped` somehow has the wrong filename which makes it start the default backend (tmux).
I'm wondering whether multiple wrappers + symlinks preserve the right filename.
