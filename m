From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.4.3 -> 0.5.0
Date: Sat, 31 Oct 2020 03:18:17 +0000
Message-ID: <102180.rc515448858@nixpkgs.nixlore.dev>
In-Reply-To: <102180.rc515446872@nixpkgs.nixlore.dev>
References: <102180@nixpkgs.nixlore.dev> <102180.rc515446872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102180#discussion_r515448858
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -15,15 +24,32 @@ rustPlatform.buildRustPackage {
> [...]
>    };
>  
> +  # tests are broken on darwin
> +  doCheck = !stdenv.isDarwin;
> +
> +  # fish needs a writable HOME for whatever reason
> +  preCheck = ''
> +    export HOME=$(mktemp -d)

I see both being used in Nixpkgs. Why should `$TMPDIR` be used over `mktemp -d`?
