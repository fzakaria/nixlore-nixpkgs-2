From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Mon, 21 Nov 2022 18:47:38 +0000
Message-ID: <200470.rc1028410676@nixpkgs.nixlore.dev>
In-Reply-To: <200470.rc1027829181@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev> <200470.rc1027829181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#discussion_r1028410676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -96,6 +107,8 @@ npmConfigHook() {
>        rm node_modules/.meow
>      fi
>  
> +    patchShebangs node_modules

If patchShebangs would be free, we would just run it on every source file and patch everything we can. node_modules is notorious for being very big and with lots of files.

How about we just search for executable files and patch those?
