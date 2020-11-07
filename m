From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: add branch 6.2
Date: Sat, 07 Nov 2020 12:03:54 +0000
Message-ID: <97683.rc519170585@nixpkgs.nixlore.dev>
In-Reply-To: <97683.patch.afd80b43f66c@nixpkgs.nixlore.dev>
References: <97683@nixpkgs.nixlore.dev> <97683.patch.afd80b43f66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97683#discussion_r519170585
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
> @@ -11,6 +11,10 @@ let
>      gccStdenv    = gccStdenv;
>      llvmPackages = llvmPackages;
>    });
> +  cmakeBuild62 = import ./cmake62.nix (args // {

The reason for the split cmake62 seems to be the change of libressl->openssl? I think it might be better for maintenance to keep one cmake.nix file and pass an option for which ssl package/declarations.
