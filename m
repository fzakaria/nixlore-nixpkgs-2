From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtube-tui: init at 0.7.0
Date: Mon, 06 Mar 2023 16:20:22 +0000
Message-ID: <219832.rc1126701000@nixpkgs.nixlore.dev>
In-Reply-To: <219832.patch.4830391e7184@nixpkgs.nixlore.dev>
References: <219832@nixpkgs.nixlore.dev> <219832.patch.4830391e7184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219832#discussion_r1126701000
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/youtube-tui/default.nix b/pkgs/applications/video/youtube-tui/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-Rz13mGqxfCU+6k2Ejvk+ZoaLirDT6VkmAIhvFdNRvuI=";
> +  };
> +  cargoHash = "sha256-qcWuh8qaOQBBebdX3D01k5yXZfifbFC+ZP0d6bJeOr0=";
> +  nativeBuildInputs = [ pkg-config python3 ];
> +  buildInputs = [ libsixel libxcb pkg-config openssl ];

```suggestion
  buildInputs = [ libsixel libxcb openssl ];
```
`pkg-config` should only go in `nativeBuildInputs` since it is only needed at build time.
