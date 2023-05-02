From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Tue, 02 May 2023 22:20:47 +0000
Message-ID: <215400.rc1183101025@nixpkgs.nixlore.dev>
In-Reply-To: <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev> <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#discussion_r1183101025
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-leptos/default.nix b/pkgs/development/tools/rust/cargo-leptos/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "leptos-rs";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-z4AqxvKu9E8GGMj6jNUAAWeqoE/j+6NoAEZWeNZ+1BA=";
> +  };
> +
> +  cargoLock.lockFile = "${src}/Cargo.lock";

```suggestion
  cargoHash = "sha256-w/9W4DXbh4G5DZ8IGUz4nN3LEjHhL7HgybHqODMFzHw=";
```
I believe the build has failed due to using the output of `src` to validate the dependency hashes. It should be fine if you go back to setting it manually. Sorry for the misleading suggestion earlier. I think I had the same issue at some point, but I was not sure if it the conditions where the same so I suggested it anyway.
