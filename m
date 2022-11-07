From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauray: init at 1.0.1
Date: Mon, 07 Nov 2022 21:22:50 +0000
Message-ID: <196855.rc1015912907@nixpkgs.nixlore.dev>
In-Reply-To: <196855.rc1015454799@nixpkgs.nixlore.dev>
References: <196855@nixpkgs.nixlore.dev> <196855.rc1015454799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196855#discussion_r1015912907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tauray/default.nix b/pkgs/applications/graphics/tauray/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "vga-group";
> +    repo = "tauray";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-Q3Dv96iptDvmBp9mIVSYzb7EnIzD1kFejwrFuc1HqdU=";
> +    fetchSubmodules = true;

The fetcher has no support for that. If it is only one it can be manually done. If there are multiple that is cumbersome. Are there options to build with a system variant? If not we could rm the replaced submodules in postFetch and then symlink ours into place.
