From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binserve: init at 0.2.0
Date: Mon, 27 Jun 2022 21:31:57 +0000
Message-ID: <179364.rc907815306@nixpkgs.nixlore.dev>
In-Reply-To: <179364.patch.96034903256e@nixpkgs.nixlore.dev>
References: <179364@nixpkgs.nixlore.dev> <179364.patch.96034903256e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179364#discussion_r907815306
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/binserve/default.nix b/pkgs/servers/binserve/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "mufeedvh";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Chm2xPB0BrLXSZslg9wnbDyHSJRQAvOtpH0Rw6w1q1s=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +  postPatch = "cp ${./Cargo.lock} Cargo.lock";

```suggestion
  postPatch = ''
    cp ${./Cargo.lock} Cargo.lock
  '';
```
