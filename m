From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Fri, 01 Jul 2022 08:16:02 +0000
Message-ID: <178869.rc911729332@nixpkgs.nixlore.dev>
In-Reply-To: <178869.patch.7141ab0f0b40@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.patch.7141ab0f0b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r911729332
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -24,6 +24,11 @@ with pkgs;
>  
>    config = callPackage ./config.nix { };
>  
> +  # we can't add 'nixpkgs.curl.tests' to hydra jobs due to 'passthru' being stripped
> +  passthruTestsForChannelBlockers = recurseIntoAttrs {

```suggestion
  # we can't add 'nixpkgs.curl.tests' to hydra jobs due to 'tests' (and 'passthru') being stripped
  packageTestsForChannelBlockers = recurseIntoAttrs {
```

The fact that they're on a package is more significant than `passthru`, which is just an implementation detail of `mkDerivation`.

`passthru` was introduced in https://github.com/NixOS/nixpkgs/commit/1014ca2ad55761b54366d853da45a11194d4f531 (2006) and only exposed the attrs inside of it. The behavior `passthru.passthru = passthru` was only added later for inspection https://github.com/NixOS/nixpkgs/commit/84fba68006259f1732a9580ba2bdcbc300300c89:

> to distinguish after the fact which attributes were part of the derivation and which came from passthru.

However, the root cause of any such ambiguity comes from the mistake that `mkDerivation` exposes all its argument attributes in the returned package attrset.

Since RFC 92, not all packages will be defined through `mkDerivation` anymore, so we should try not to perpetuate its jargon and keep things simple.
