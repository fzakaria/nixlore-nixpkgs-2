From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apr: fix cross compile
Date: Wed, 24 Aug 2022 22:02:59 +0000
Message-ID: <188116.rc954336925@nixpkgs.nixlore.dev>
In-Reply-To: <188116.patch.16db6bc7e4e4@nixpkgs.nixlore.dev>
References: <188116@nixpkgs.nixlore.dev> <188116.patch.16db6bc7e4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188116#discussion_r954336925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/apr/default.nix b/pkgs/development/libraries/apr/default.nix
> @@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/apache/apr/commit/866e1df66be6704a584feaf5c3d241e3d631d03a.patch";
>        sha256 = "0hhm5v5wx985c28dq6d9ngnyqihpsphq4mw7rwylk39k2p90ppcm";
>      })
> +    (fetchpatch {
> +      url = "https://830833.bugs.gentoo.org/attachment.cgi?id=761676";
> +      sha256 = "sha256-rsouJp1o7p0d+AJ5KvyhUU79vAJOcVHEuwSEKaCEGa8=";
> +    })
>    ] ++ lib.optionals stdenv.isDarwin [ ./is-this-a-compiler-bug.patch ];

Do you know by chance if this patch is still required and could be made unconditional?
