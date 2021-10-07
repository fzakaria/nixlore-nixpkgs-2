From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godns: init at 2.5
Date: Thu, 07 Oct 2021 21:14:33 +0000
Message-ID: <140827.rc724538500@nixpkgs.nixlore.dev>
In-Reply-To: <140827.rc724461914@nixpkgs.nixlore.dev>
References: <140827@nixpkgs.nixlore.dev> <140827.rc724461914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140827#discussion_r724538500
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/godns/default.nix b/pkgs/tools/networking/godns/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-FZLDaMrPEyoTGFmGBlpqPWsMuobqwkBaot5qjcRJe9w=";
> +
> +  # Some tests require internet access, broken in sandbox
> +  doCheck = false;
> +
> +  ldflags = [ "-X main.Version=${version}" ];

They may be used frequently but they aren't a good default. Some upstreams don't bother with it at all or it may need to be set conditionally e.g. linux and not darwin or for only some of the binaries in a package.
