From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2: init at unstable 2021-11-30
Date: Fri, 03 Dec 2021 09:21:04 +0000
Message-ID: <124000.rc761768678@nixpkgs.nixlore.dev>
In-Reply-To: <124000.patch.dd3af2001b9d@nixpkgs.nixlore.dev>
References: <124000@nixpkgs.nixlore.dev> <124000.patch.dd3af2001b9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124000#discussion_r761768678
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/bin.nix b/pkgs/development/compilers/open-watcom/bin.nix
> @@ -87,6 +87,7 @@ in
>  stdenvNoCC.mkDerivation rec {
>    pname = "open-watcom-bin";
>    version = "1.9";
> +  name = "${pname}-unwrapped-${version}";

You can drop this, if you set `name` to `"open-watcom-bin-unwrapped"`. Same in `v2.nix` below. It's customary to either have pname + version or only name.
