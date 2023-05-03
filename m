From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: use __noChroot to avoid permission errors
Date: Wed, 03 May 2023 09:20:35 +0000
Message-ID: <228696.rc1183441113@nixpkgs.nixlore.dev>
In-Reply-To: <228696.rc1183414975@nixpkgs.nixlore.dev>
References: <228696@nixpkgs.nixlore.dev> <228696.rc1183414975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228696#discussion_r1183441113
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -8,6 +8,8 @@ assert stdenv.isDarwin;
>  stdenv.mkDerivation {
>    pname = "xcode-wrapper${lib.optionalString allowHigher "-plus"}";
>    inherit version;
> +  # Fix 'xcodebuild: Operation not permitted' when 'sandbox=relaxed' is used.

Sure, that's a good point.
