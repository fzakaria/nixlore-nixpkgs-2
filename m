From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] nixified-ai
Date: Sun, 19 Nov 2023 15:44:06 +0000
Message-ID: <260968.rc1398423805@nixpkgs.nixlore.dev>
In-Reply-To: <260968.patch.1b14a4ccfdeb@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev> <260968.patch.1b14a4ccfdeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968#discussion_r1398423805
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blip/default.nix b/pkgs/development/python-modules/blip/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "48211a1594f1321b00f14c9f7a5b4813144b2fb9";
> +    sha256 = "sha256-0IO+3M/Gy4VrNBFYYgZB2CzWhT3PTGBXNKPad61px5k=";
> +  };
> +
> +
> +  buildPhase = ''
> +    mkdir -p $out/lib/python3.10/site-packages
> +    cp -R ./ $out/lib/python3.10/site-packages/blip/

`lib/python3.10/site-packages` -> `${python.sitePackages}`, but can I suggest that instead of custom `buildPhase`s we just add our own [`pyproject.toml`](https://github.com/SomeoneSerge/pkgs/blob/df599c26db7404aafb95e9bf2182c87360463f0d/python-packages/by-name/sa/salesforce-blip/pyproject.toml) file in postPatch: https://github.com/SomeoneSerge/pkgs/blob/df599c26db7404aafb95e9bf2182c87360463f0d/python-packages/by-name/sa/salesforce-blip/package.nix#L34.

This way we can just set [`pyproject = true`](https://github.com/SomeoneSerge/pkgs/blob/df599c26db7404aafb95e9bf2182c87360463f0d/python-packages/by-name/sa/salesforce-blip/package.nix#L21) and avoid having any custom phases, and we'd also generate the `.dist-info` for our package.

We could also open the respective PRs to at least try to upstream the `pyproject.toml`s
