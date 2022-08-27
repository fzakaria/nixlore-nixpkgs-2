From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] magnifier: init (and new maintainer)
Date: Sat, 27 Aug 2022 16:31:07 +0000
Message-ID: <188449.rc956600205@nixpkgs.nixlore.dev>
In-Reply-To: <188449.rc956581141@nixpkgs.nixlore.dev>
References: <188449@nixpkgs.nixlore.dev> <188449.rc956581141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188449#discussion_r956600205
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/magnifier/default.nix b/pkgs/tools/security/magnifier/default.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, llvmPackages_14

My bad, I phrased that cryptically. You basically need to do this:
```nix
   magnifier = callPackage ../tools/security/magnifier {
     llvmPackages = llvmPackages_14;
   };
```
