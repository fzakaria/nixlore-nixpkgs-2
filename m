From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] imapsync: 1.727 -> 2.140
Date: Sat, 28 Aug 2021 22:55:38 +0000
Message-ID: <128462.rc697927695@nixpkgs.nixlore.dev>
In-Reply-To: <128462.rc691700345@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev> <128462.rc691700345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462#discussion_r697927695
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
> @@ -1,10 +1,13 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1a9dpnzmi2lhqwj3skvxl62kc911my0x64x2djqn89cj52c5lhaa";
>    };
>  
>    patchPhase = ''

I was totally blind in assuming those would be hard deps - this is fixed now using patches as:
- `substituteInPlace` should usually be used instead of `sed`
- `substituteInPlace` doesn't a non-hackish/stable way of dropping the `test_cpanm` execution (although this actually wouldn't have mattered, as its returncode isn't checked anyways)
- dropping `patchPhase` also made sense due to 5b3d2ad8a08f3d96a137d35685111a306f111b78
- another minor patch for `Makefile` to create the required `W` directory was needed as well
