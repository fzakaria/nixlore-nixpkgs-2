From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: support setting test-threads
Date: Thu, 10 Sep 2020 13:46:39 +0000
Message-ID: <97603.rc486353179@nixpkgs.nixlore.dev>
In-Reply-To: <97603.patch.e4c71e6c6c76@nixpkgs.nixlore.dev>
References: <97603@nixpkgs.nixlore.dev> <97603.patch.e4c71e6c6c76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97603#discussion_r486353179
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -29,6 +29,7 @@
>  , target ? null
>  , cargoVendorDir ? null
>  , checkType ? buildType
> +, singleTestThread ? false

How about?

```
enableParallelTesting ? true
```

This seems a bit more consistent with `enableParallelBuilding`.
