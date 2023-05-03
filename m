From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: use __noChroot to avoid permission errors
Date: Wed, 03 May 2023 08:57:15 +0000
Message-ID: <228696.rc1183414975@nixpkgs.nixlore.dev>
In-Reply-To: <228696.patch.8fd4097529b4@nixpkgs.nixlore.dev>
References: <228696@nixpkgs.nixlore.dev> <228696.patch.8fd4097529b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228696#discussion_r1183414975
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -8,6 +8,8 @@ assert stdenv.isDarwin;
>  stdenv.mkDerivation {
>    pname = "xcode-wrapper${lib.optionalString allowHigher "-plus"}";
>    inherit version;
> +  # Fix 'xcodebuild: Operation not permitted' when 'sandbox=relaxed' is used.

I would expect a comment like this:

https://github.com/NixOS/nixpkgs/blob/26dfd6de3fbb67a78572957a91fc5ede000b14b2/pkgs/development/haskell-modules/generic-stack-builder.nix#L25-L26

From the previous discussion, I felt that it was misinterpreted to mean that the build would succeed when the sandbox is enabled.
