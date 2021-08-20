From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplug: init at 0.4.0
Date: Fri, 20 Aug 2021 21:27:26 +0000
Message-ID: <134949.rc693227362@nixpkgs.nixlore.dev>
In-Reply-To: <134949.rc693063730@nixpkgs.nixlore.dev>
References: <134949@nixpkgs.nixlore.dev> <134949.rc693063730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134949#discussion_r693227362
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/inputplug/default.nix b/pkgs/tools/X11/inputplug/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "andrewshadura";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "02pslkjrc20wjc8zr7fck9djbhyahh25xlva7pcabyp4jlh2kf8f";
> +  };
> +
> +  cargoPatches = [ ./cargo-lock.patch ];

It shouldn't be needed if you use `fetchCrate`, the crates.io version includes a [`Cargo.lock`](https://docs.rs/crate/inputplug/0.4.0/source/Cargo.lock)
