From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 22:00:32 +0000
Message-ID: <209870.rc1093776168@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093776168
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -155,6 +156,7 @@ stdenv.mkDerivation {
>      inherit expand-response-params;
>  
>      inherit nixSupport;
> +    inherit (cc.passthru) isFromBootstrapFiles;

It's very confusing to see `isFromBootstrapFiles` for a wrapper. For `cc` binary it's somewhat tractable to understand. But for a wrapper that pulls in external libraries and default header paths it's ambiguous. I would suggest keeping it to `cc.cc` unless it's too inconvenient.
