From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sun, 18 Jun 2023 02:16:14 +0000
Message-ID: <216003.rc1233175560@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215047424@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215047424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1233175560
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +mkDerivation rec {
> +  pname = "input-leap";
> +  version = "unstable-2023-05-24";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;

1. Things that will never change should not be parameterized. 

2. There is no real benefit of using `pname` as a parameter for other attributes

This is not like `version`, that will change after every new release.

3. `pname` is not always useful as parameter. 

Examples:

- openmsx != openMSX
- bochs-emu != bochs
- Bochs != bochs
- TECO != teco
- Imaging != pil (I am still waiting for a function that transforms pil into Imaging!)

4. Using a useless parameterization creates a dependency link in the evaluation graph of the code, complicating its static evaluation analisys for nothing besides a dubious aesthetics.
