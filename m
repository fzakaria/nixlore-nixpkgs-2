From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mako: Add missing check dependency
Date: Tue, 26 Jul 2022 22:12:03 +0000
Message-ID: <182938.rc930454434@nixpkgs.nixlore.dev>
In-Reply-To: <182938.patch.2a4169019ec4@nixpkgs.nixlore.dev>
References: <182938@nixpkgs.nixlore.dev> <182938.patch.2a4169019ec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182938#discussion_r930454434
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Mako/default.nix b/pkgs/development/python-modules/Mako/default.nix
> @@ -52,7 +54,7 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTestPaths = [
> -    # lingua dependency is not packaged

We are actually running some lingua-related tests though right? Otherwise adding it as a `checkInput` is pointless. And disabling a test because it raises a type error gives no indication that it's not Actually Broken.
