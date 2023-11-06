From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Mon, 06 Nov 2023 21:25:18 +0000
Message-ID: <233628.rc1384011637@nixpkgs.nixlore.dev>
In-Reply-To: <233628.patch.9bc04e4eeb71@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev> <233628.patch.9bc04e4eeb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#discussion_r1384011637
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -159,9 +163,101 @@ rec {
> [...]
> +        # removed, there will no longer be any need to modify any
> +        # values from args.rust.platform, so we can drop all the
> +        # "args ? rust" etc. checks, and merge args.rust.platform in
> +        # /after/.
> +        platform = rust.platform or {} // {
> +          # https://doc.rust-lang.org/reference/conditional-compilation.html#target_arch
> +          arch =
> +            /**/ if rust ? platform.arch then rust.platform.arch

```suggestion
            /**/ if rust ? platform then rust.platform.arch
```
