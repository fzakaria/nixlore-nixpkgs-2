From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: 1.6.0 -> 1.7.0
Date: Sat, 23 Apr 2022 03:21:48 +0000
Message-ID: <169708.rc856836254@nixpkgs.nixlore.dev>
In-Reply-To: <169708.patch.d704edb7751e@nixpkgs.nixlore.dev>
References: <169708@nixpkgs.nixlore.dev> <169708.patch.d704edb7751e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169708#discussion_r856836254
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/morph/default.nix b/pkgs/tools/package-management/morph/default.nix
> @@ -2,33 +2,28 @@
> [...]
>  
>    postInstall = ''
>      mkdir -p $lib
>      cp -v ./data/*.nix $lib
> -    wrapProgram $out/bin/morph --prefix PATH : ${lib.makeBinPath [ openssh ]};
>    '';
>  
> +  vendorSha256 = "08zzp0h4c4i5hk4whz06a3da7qjms6lr36596vxz0d8q0n7rspr9";

Ideally `vendorSha256` should be bellow `src`.
And jump one line between phases.
