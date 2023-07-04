From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: fix getopt path on darwin
Date: Tue, 04 Jul 2023 10:32:24 +0000
Message-ID: <241457.rc1251842374@nixpkgs.nixlore.dev>
In-Reply-To: <241457.patch.07f072968ca1@nixpkgs.nixlore.dev>
References: <241457@nixpkgs.nixlore.dev> <241457.patch.07f072968ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241457#discussion_r1251842374
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passage/darwin-getopt-path.patch b/pkgs/tools/security/passage/darwin-getopt-path.patch
> @@ -7,6 +7,6 @@ index 9a1fda8..4f7ce3d 100644
>   }
>   
>  -GETOPT="$({ test -x /usr/local/opt/gnu-getopt/bin/getopt && echo /usr/local/opt/gnu-getopt; } || brew --prefix gnu-getopt 2>/dev/null || { command -v port &>/dev/null && echo /opt/local; } || echo /usr/local)/bin/getopt"
> -+GETOPT="@GETOPT@"
> ++GETOPT="@getopt@/bin/getopt"

```suggestion
+GETOPT="@getopt@"
```
