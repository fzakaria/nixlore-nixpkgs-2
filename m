From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nginx: Fix off-by-one in DNS resolver heap write
Date: Tue, 25 May 2021 22:37:25 +0000
Message-ID: <124433.rc639253072@nixpkgs.nixlore.dev>
In-Reply-To: <124433.rc639252380@nixpkgs.nixlore.dev>
References: <124433@nixpkgs.nixlore.dev> <124433.rc639252380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124433#discussion_r639253072
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -116,6 +116,14 @@ stdenv.mkDerivation {
>        '';
>      })
>      ./nix-skip-check-logs-path.patch
> +    (fetchpatch {

Because it needs the `extraPrefix` special casing, that is only in `fetchpatch`.
