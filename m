From: "zombiezen" <zombiezen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghz: init at 0.109.0
Date: Sat, 30 Jul 2022 02:39:26 +0000
Message-ID: <183514.rc933720089@nixpkgs.nixlore.dev>
In-Reply-To: <183514.rc932990695@nixpkgs.nixlore.dev>
References: <183514@nixpkgs.nixlore.dev> <183514.rc932990695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183514#discussion_r933720089
X-GitHub-Login: zombiezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ghz/default.nix b/pkgs/tools/networking/ghz/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "bojand";
> +    repo = "ghz";
> +    rev = "v${version}";
> +    sha256 = "sha256-5l2PeN+VxTaORAkmAfI9TCGd4W6y8BFs/eY4T9nYJuc=";
> +  };
> +  proxyVendor = true;

I am not certain, but IIUC `proxyVendor` ensures that the checksum matches even when operating on case-insensitive filesystems. The [go.sum](https://github.com/bojand/ghz/blob/0d77cec5cfe83f13b3f5f877f9ab0a375369ecc9/go.sum) lists some dependencies with uppercase characters in the import path, so I figured I would proxy to be safe.
