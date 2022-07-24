From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] benthos: init at 4.3.0
Date: Sun, 24 Jul 2022 05:43:02 +0000
Message-ID: <182573.rc928199291@nixpkgs.nixlore.dev>
In-Reply-To: <182573.patch.b1d98133c097@nixpkgs.nixlore.dev>
References: <182573@nixpkgs.nixlore.dev> <182573.patch.b1d98133c097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182573#discussion_r928199291
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/benthos/default.nix b/pkgs/development/tools/benthos/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "benthos";
> +    rev = "v${version}";
> +    sha256 = "sha256-tRB9eTeyEyPkiR/sph76CMbPjJUNoDzfYuHmtFAzY7E=";
> +  };
> +
> +  vendorSha256 = "sha256-nnaBQ7ADdAdo/+RQzXJHBBpXgTmxny0O/ij+eWsS5YM=";
> +
> +  proxyModule = true;

This isn't a valid argument to `buildGoModule`. Did you mean `proxyVendor`? Please test building with `proxyVendor` set to true and false, and if it builds successfully when it's false, don't set it (false is the default).
