From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Wed, 30 Sep 2020 04:11:15 +0000
Message-ID: <90430.rc497232387@nixpkgs.nixlore.dev>
In-Reply-To: <90430.rc450558460@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.rc450558460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r497232387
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

> you don't have to use wrapProgram which by default makes a .<name>-wrapped, you can also just do makeWrapper and explicitly set what the target filename will be

You were right, I fixed this issue in 3e4b34d
