From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Tue, 12 Apr 2022 12:25:44 +0000
Message-ID: <166879.rc848374892@nixpkgs.nixlore.dev>
In-Reply-To: <166879.rc848348642@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev> <166879.rc848348642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#discussion_r848374892
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -181,6 +181,26 @@ with pkgs;
>        }
>      '');
>  
> +  # libtool.m4 prior to version 2.4.7 invokes "/usr/bin/file", and is vendored into many ./configure scripts
> +  replaceUsrBinFile =

I think it would be logical to make this part of `fixLibtool` in `pkgs/stdenv/generic/setup.sh`.
