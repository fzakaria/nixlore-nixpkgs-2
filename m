From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dar: cleanup
Date: Tue, 22 Nov 2022 17:47:27 +0000
Message-ID: <202310.rc1029654521@nixpkgs.nixlore.dev>
In-Reply-To: <202310.patch.6061e43de34e@nixpkgs.nixlore.dev>
References: <202310@nixpkgs.nixlore.dev> <202310.patch.6061e43de34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202310#discussion_r1029654521
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
> @@ -47,20 +45,18 @@ stdenv.mkDerivation rec {
> [...]
> +  hardeningDisable = [ "format" ];
> +
>    postInstall = ''
>      # Disable html help
>      rm -r "$out"/share/dar
>    '';
>  
> -  enableParallelBuilding = true;

Why was this removed? I don't think it's enabled by default unless you use `cmake`, `meson`, `ninja` or something like it
