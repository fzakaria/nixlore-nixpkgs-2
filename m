From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: 4.0.12 -> 4.2.8
Date: Sun, 19 Jul 2020 21:03:42 +0000
Message-ID: <92719.rc456955408@nixpkgs.nixlore.dev>
In-Reply-To: <92719.rc456916987@nixpkgs.nixlore.dev>
References: <92719@nixpkgs.nixlore.dev> <92719.rc456916987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92719#discussion_r456955408
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -11,6 +11,17 @@ with stdenv.lib;
>  }@args:
>  
>  let
> +  ifdef = if versionAtLeast version "4.2"
> +    then { python = python38.withPackages (ps: with ps; [ pyyaml cheetah3 psutil setuptools ]);
> +            scons = scons;

this reads a bit clearer to me, though admittedly i am a novice here.
