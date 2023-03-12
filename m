From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmitool: add enterprise-numbers file
Date: Sun, 12 Mar 2023 11:00:14 +0000
Message-ID: <220508.rc1133232513@nixpkgs.nixlore.dev>
In-Reply-To: <220508.patch.18f5a88386cf@nixpkgs.nixlore.dev>
References: <220508@nixpkgs.nixlore.dev> <220508.patch.18f5a88386cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220508#discussion_r1133232513
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ipmitool/default.nix b/pkgs/tools/system/ipmitool/default.nix
> @@ -16,7 +23,9 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      substituteInPlace configure.ac \
> -      --replace 'AC_MSG_WARN([** Neither wget nor curl could be found.])' 'AM_CONDITIONAL([DOWNLOAD], [false])'
> +      --replace 'AC_MSG_WARN([** Neither wget nor curl could be found.])' 'AM_CONDITIONAL([DOWNLOAD], [true])'
> +
> +    cat ${iana-enterprise-numbers} >enterprise-numbers

Just use cp or ln here.
