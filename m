From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: init at 0.8.9
Date: Mon, 15 Aug 2022 16:20:57 +0000
Message-ID: <186669.rc945919540@nixpkgs.nixlore.dev>
In-Reply-To: <186669.rc945913551@nixpkgs.nixlore.dev>
References: <186669@nixpkgs.nixlore.dev> <186669.rc945913551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186669#discussion_r945919540
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    "-X github.com/netbirdio/netbird/client/system.version=${version}"
> +    "-X main.builtBy=nix"
> +  ];
> +
> +  # needs network access
> +  doCheck = false;
> +
> +  CGO_ENABLED = if ui then 1 else 0;

`CGO_ENABLED` must be either 1 or 0, true or false would be a wrong value.
https://pkg.go.dev/cmd/cgo
 > The cgo tool is enabled by default for native builds on systems where it is expected to work. It is disabled by default when cross-compiling. You can control this by setting the CGO_ENABLED environment variable when running the go tool: set it to 1 to enable the use of cgo, and to 0 to disable it.
