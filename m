From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: fix configure script when using clang 16
Date: Thu, 01 Jun 2023 03:49:57 +0000
Message-ID: <235121.rc1212534745@nixpkgs.nixlore.dev>
In-Reply-To: <235121.rc1211864560@nixpkgs.nixlore.dev>
References: <235121@nixpkgs.nixlore.dev> <235121.rc1211864560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235121#discussion_r1212534745
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unzip/implicit-declarations-fix.patch b/pkgs/tools/archivers/unzip/implicit-declarations-fix.patch
> @@ -0,0 +1,22 @@
> [...]
> +   return 0;
> +@@ -419,6 +419,9 @@
> +
> + echo Check for directory libraries
> + cat > conftest.c << _EOF_
> ++typedef struct _dir DIR;
> ++DIR* opendir(const char*);
> ++int closedir(DIR*);

I agree it’s a bad test. It just checks for the first library that happens not to have missing symbols when you try to link it. I went ahead and pushed a commit to use the headers.
