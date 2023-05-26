From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charasay: init at 2.0.0
Date: Fri, 26 May 2023 21:38:51 +0000
Message-ID: <234029.rc1207396244@nixpkgs.nixlore.dev>
In-Reply-To: <234029.patch.44ac2336097f@nixpkgs.nixlore.dev>
References: <234029@nixpkgs.nixlore.dev> <234029.patch.44ac2336097f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234029#discussion_r1207396244
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/charasay/default.nix b/pkgs/tools/misc/charasay/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-99lMXgSHgxKc0GHnRRciMoZ+rQJyMAx+27fj6NkXxds=";
> +  };
> +
> +  cargoHash = "sha256-0la16XinseOXPH2mvdYD7ZquvF2dju4UPBwl5VrTEZA=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +

this should fix aarch64-linux

```suggestion

  postPatch = ''
    rm .cargo/config
  '';

```
