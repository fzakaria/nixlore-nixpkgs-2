From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Wed, 05 Aug 2020 14:05:39 +0000
Message-ID: <94637.rc465751708@nixpkgs.nixlore.dev>
In-Reply-To: <94637.rc465495754@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.rc465495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r465751708
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -251,7 +251,7 @@ postInstall() {
>      fi
>  
>      if type "install_name_tool"; then
> -        for i in "${!outputLib}"/lib/*.*.dylib; do
> +        for i in "${!outputLib}"/lib/*.*.dylib "${!outputLib}"/lib/*.so.[0-9]; do

Yep, looks like it. They still make weird linux-soname based assumptions around how the structure works, but I think we could just set this as a make variable (or patch it) to fix. Probably the better way to fix it!
