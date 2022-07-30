From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-rust: init at 3.1.0
Date: Sat, 30 Jul 2022 10:40:09 +0000
Message-ID: <183943.rc933785475@nixpkgs.nixlore.dev>
In-Reply-To: <183943.patch.ea836299d645@nixpkgs.nixlore.dev>
References: <183943@nixpkgs.nixlore.dev> <183943.patch.ea836299d645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183943#discussion_r933785475
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-rust/default.nix b/pkgs/development/tools/protoc-gen-rust/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoBuildFlags = ["--bin" "protoc-gen-rust"];
> +
> +  # This patch is necessary as the repo doesn't provide a Cargo.lock
> +  cargoPatches = [
> +    ./add-Cargo-lock.patch
> +  ];
> +
> +  doCheck = false;

```suggestion
  nativeBuildInputs = [ protobuf ];
  doCheck = true;
```
