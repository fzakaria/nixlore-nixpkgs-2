From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: 1.85 -> 2.05
Date: Thu, 30 Jun 2022 12:35:22 +0000
Message-ID: <178581.rc910973560@nixpkgs.nixlore.dev>
In-Reply-To: <178581.rc910933578@nixpkgs.nixlore.dev>
References: <178581@nixpkgs.nixlore.dev> <178581.rc910933578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178581#discussion_r910973560
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -1,35 +1,35 @@
> [...]
>  
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  postInstall = ''
> +    for f in lesspipe.sh lesscomplete; do
> +      wrapProgram "$out/bin/$f" --prefix-each PATH : "${lib.makeBinPath [ file gnused procps ]}"
> +    done
> +  '';

Yes, this has been quite easy before. Since there was `filecmd` function which you just needed to overwrite. Now `file` is used in several places and it seemed way to clumsy to do this now...

I could add `file`, `sed` and `ps` functions to the top of each file, which just call the hard-coded binaries... WDYT?
