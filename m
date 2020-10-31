From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.4.3 -> 0.5.0
Date: Sat, 31 Oct 2020 02:53:02 +0000
Message-ID: <102180.rc515446872@nixpkgs.nixlore.dev>
In-Reply-To: <102180.patch.f5ac1c66f05f@nixpkgs.nixlore.dev>
References: <102180@nixpkgs.nixlore.dev> <102180.patch.f5ac1c66f05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102180#discussion_r515446872
X-GitHub-Login: marsam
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

nitpick
```suggestion
    export HOME=$TMPDIR
```
