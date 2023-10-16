From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] writers: add data-centric writers
Date: Mon, 16 Oct 2023 07:30:56 +0000
Message-ID: <244835.rc1360229406@nixpkgs.nixlore.dev>
In-Reply-To: <244835.patch.504e42b559d7@nixpkgs.nixlore.dev>
References: <244835@nixpkgs.nixlore.dev> <244835.patch.504e42b559d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244835#discussion_r1360229406
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
> @@ -12,29 +12,62 @@
> [...]
> +        exit 1
> +      fi
> +
> +      touch $out
>      '';
>  
> -    fish = writeFishBin "test-writers-fish-bin" ''
> +  expectDataEqual = { file, expected }:

You could use `testers.testEqualContents` instead.
