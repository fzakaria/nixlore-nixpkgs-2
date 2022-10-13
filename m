From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perceptualdiff: unbreak on aarch64-darwin
Date: Thu, 13 Oct 2022 01:42:00 +0000
Message-ID: <195686.rc994032090@nixpkgs.nixlore.dev>
In-Reply-To: <195686.patch.fd0989d64cd7@nixpkgs.nixlore.dev>
References: <195686@nixpkgs.nixlore.dev> <195686.patch.fd0989d64cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195686#discussion_r994032090
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -39,6 +39,8 @@ stdenv.mkDerivation {
>    ] ++ lib.optionals stdenv.isDarwin [
>      darwin.cctools
>      fixDarwinDylibNames
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    autoSignDarwinBinariesHook

I think this can be made unconditional, it will work on x86_64 as well:
```suggestion
    autoSignDarwinBinariesHook
    darwin.cctools
    fixDarwinDylibNames
```

I see most other derivations make it conditional on aarch64, @NixOS/darwin-maintainers is that intentional?
