From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: fix configure script when using clang 16
Date: Wed, 31 May 2023 17:28:35 +0000
Message-ID: <235121.rc1212061147@nixpkgs.nixlore.dev>
In-Reply-To: <235121.rc1211864560@nixpkgs.nixlore.dev>
References: <235121@nixpkgs.nixlore.dev> <235121.rc1211864560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235121#discussion_r1212061147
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

My reasoning for not using the headers here is that this particular test is determining which library has those symbols. It checks which headers to include later. I was trying to preserve that original separation of checks.

In practice, it shouldn’t matter for the platforms nixpkgs supports. If you’d rather I not bother, I can push an updated patch that just includes those headers.
