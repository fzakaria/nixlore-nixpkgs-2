From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Tue, 07 Jul 2020 01:31:41 +0000
Message-ID: <90430.rc450562512@nixpkgs.nixlore.dev>
In-Reply-To: <90430.rc450558460@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.rc450558460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r450562512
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

Yes, though wrapProgram already sets the expected filename.
I belive the problem is that one `makeWrapper` is calling another.
