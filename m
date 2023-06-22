From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flaca: init at 2.2.1
Date: Thu, 22 Jun 2023 15:28:03 +0000
Message-ID: <239210.rc1238698581@nixpkgs.nixlore.dev>
In-Reply-To: <239210.patch.3d9ecdd65d9f@nixpkgs.nixlore.dev>
References: <239210@nixpkgs.nixlore.dev> <239210.patch.3d9ecdd65d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239210#discussion_r1238698581
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/flaca/default.nix b/pkgs/applications/graphics/flaca/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "Blobfolio";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-RXMqPpQM2h6EtIIH8Ix31euC7zK3v2QohZqouNlK7rM=";
> +  };
> +
> +  cargoPatches = [ ./cargo-lock.patch ];
> +  cargoHash = "sha256-z8nqpaSz5dZuoDJUgX1n+6gwFYsS42xwgCn7RnzBXbw=";

Please use the following instead :)

```suggestion
  # upstream does not provide a Cargo.lock
  cargoLock.lockFile = ./Cargo.lock;
  postPatch = ''
    ln -s ${./Cargo.lock} Cargo.lock
  '';
```

And replace `./cargo-lock.patch` with the actual `Cargo.lock` (plain, not as `diff`)
