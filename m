From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: work around clang 16 function pointer errors
Date: Thu, 07 Sep 2023 21:51:19 +0000
Message-ID: <252484.rc1319149905@nixpkgs.nixlore.dev>
In-Reply-To: <252484.rc1319127574@nixpkgs.nixlore.dev>
References: <252484@nixpkgs.nixlore.dev> <252484.rc1319127574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252484#discussion_r1319149905
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vala/setup-hook.sh b/pkgs/development/compilers/vala/setup-hook.sh
> @@ -5,8 +5,16 @@ make_vala_find_vapi_files() {
>      fi
>  }
>  
> +disable_clang_pointer_warning() {
> +    NIX_CFLAGS_COMPILE+=" -Wno-incompatible-function-pointer-types"

It looks like this flag is supported by all clang and GCC versions available in nixpkgs. I’ll rework to make it apply unconditionally.
