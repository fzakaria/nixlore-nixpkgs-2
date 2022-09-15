From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: allow not passing a FOD hash
Date: Thu, 15 Sep 2022 19:08:52 +0000
Message-ID: <190925.rc972336679@nixpkgs.nixlore.dev>
In-Reply-To: <190925.patch.2865538228ff@nixpkgs.nixlore.dev>
References: <190925@nixpkgs.nixlore.dev> <190925.patch.2865538228ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190925#discussion_r972336679
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> @@ -30,7 +30,9 @@ in
>  let hash_ =
>    if args ? hash then { outputHashAlgo = null; outputHash = args.hash; }
>    else if args ? sha256 then { outputHashAlgo = "sha256"; outputHash = args.sha256; }
> -  else throw "fetchCargoTarball requires a hash for ${name}";
> +  # Prints 'warning: empty hash found, assuming <lib.fakeHash>', generates the FOD hash, and exits afterwards.
> +  # This is useful because it allows you to generate the output hash without any boilerplate.

```suggestion
```

~~Technically we're not supposed to do this.  Everybody does though, but we probably shouldn't *encourage* it.~~

https://github.com/NixOS/nixpkgs/blob/ddb18ca71d12ea4edfebe7a9241419ab6fd4f2e7/doc/contributing/coding-conventions.chapter.md?plain=1#L503

~~IMHO we should instead add some kind of `require-tls` option, but that probably has to be threaded down through nixpkgs and into nix itself.~~

Edit: looks like this got fixed but the manual didn't get updated.  See #191378
