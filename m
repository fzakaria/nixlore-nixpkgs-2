From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libpurecool: init at 0.6.4
Date: Mon, 08 Feb 2021 16:11:42 +0000
Message-ID: <112403.rc572171848@nixpkgs.nixlore.dev>
In-Reply-To: <112403.rc572128952@nixpkgs.nixlore.dev>
References: <112403@nixpkgs.nixlore.dev> <112403.rc572128952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112403#discussion_r572171848
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libpurecool/default.nix b/pkgs/development/python-modules/libpurecool/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sha256 = "1kwbinbg0i4fca1bpx6jwa1fiw71vg0xa89jhq4pmnl5cn9c8kqx";
> +  };
> +
> +  # Remove vendorized zeroconf, https://github.com/etheralm/libpurecool/issues/33
> +  postPatch = ''
> +    rm -rf libpurecool/zeroconf.py
> +    substituteInPlace libpurecool/dyson_pure_cool_link.py --replace \
> +      "from .zeroconf import ServiceBrowser, Zeroconf" "from zeroconf import ServiceBrowser, Zeroconf"

Changed.
