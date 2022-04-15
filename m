From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Fri, 15 Apr 2022 06:21:04 +0000
Message-ID: <163226.rc851084107@nixpkgs.nixlore.dev>
In-Reply-To: <163226.r943178991@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev> <163226.r943178991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#discussion_r851084107
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/persistent-evdev/persistent-evdev-udev-rules.nix b/pkgs/servers/persistent-evdev/persistent-evdev-udev-rules.nix
> @@ -0,0 +1,26 @@
> [...]
> +  udevRules = fetchurl {
> +    url = "https://raw.githubusercontent.com/aiberia/persistent-evdev/bc38d5b6213b984d6b184f96a8ea4d9bef792f53/udev/60-persistent-input-uinput.rules";
> +    sha256 = "19lrlgydpyggk4w14966v1yfxrkizjhqmfzxrpilwx949ij83v8i";
> +  };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''

fetchurl supports both `postFetch` to run this shell fragment and `meta` to add metadata. no need to wrap it in another derivation only to add those two. (only snag is that fetchurl *doesn't* have a pname, only a `name`)
