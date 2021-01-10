From: "Stupremee" <Stupremee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-binutils: init at 0.3.3
Date: Sun, 10 Jan 2021 20:16:51 +0000
Message-ID: <108410.rc554617104@nixpkgs.nixlore.dev>
In-Reply-To: <108410.rc554462381@nixpkgs.nixlore.dev>
References: <108410@nixpkgs.nixlore.dev> <108410.rc554462381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108410#discussion_r554617104
X-GitHub-Login: Stupremee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-binutils/default.nix b/pkgs/development/tools/rust/cargo-binutils/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = fetchFromGitHub {
> +      owner = "rust-embedded";
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "sha256-Dgn+f4aSsDSh+RC8yvt3ydkdtwib5jEVsnZkod5c7Vo=";
> +    };
> +  in runCommand "source" { } ''
> +    cp -R ${repo} $out

One of the maintainers of cargo-binutils [said](https://github.com/rust-embedded/cargo-binutils/pull/99#issuecomment-757503230) that they won't push the `Cargo.lock` file
