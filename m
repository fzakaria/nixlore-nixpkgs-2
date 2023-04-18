From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: Refactor to allow version override
Date: Tue, 18 Apr 2023 15:39:30 +0000
Message-ID: <225894.rc1170226009@nixpkgs.nixlore.dev>
In-Reply-To: <225894.rc1165556574@nixpkgs.nixlore.dev>
References: <225894@nixpkgs.nixlore.dev> <225894.rc1165556574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225894#discussion_r1170226009
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
> @@ -25,51 +25,54 @@
> [...]
> +, objects-version ? "1.3.8"
> +, objects-sha256 ? "sha256-7fKv2dSsWJ/YIneyVeuPMjdNI/kgJ7zkMoAgV/s240w="
> +, openmsx-version ? "1.1.0"
> +, openmsx-sha256 ? "sha256-SqTYJSst1tgVot/c4seuPQVoxnqWiM2Jb/pP3mHtkKs="
> +, opensfx-version ? "1.0.2"
> +, opensfx-sha256 ? "sha256-AMuCpq1Hszi2Vikto/cX9g81LwBDskaRMTLxNzU0/Gk="
> +, title-sequences-version ? "0.4.0"
> +, title-sequences-sha256 ? "sha256-anqCZkhYoaxPu3MYCYSsFFngOmPp2wnx2MGb0hj6W5U="

First, thanks a lot for this PR and the proposed changes. However, I have to agree with @SuperSandro2000 that the proposed changes are looking kind of messy.

Could you try to allow overwriting the different sources as suggested and change the version check to use the appropriate source's rev? I just gave it a shoot in the REPL:
```
nix-repl> exampleSrc = fetchFromGitHub{owner = "foo"; repo = "bar"; rev = "v23"; sha256 = lib.fakeSha256;}

nix-repl> exampleSrc.rev
"v23"
```
