From: "khrj" <khrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dprint: init at 0.15.0
Date: Sat, 03 Jul 2021 04:59:14 +0000
Message-ID: <128784.rc663317910@nixpkgs.nixlore.dev>
In-Reply-To: <128784.rc661880486@nixpkgs.nixlore.dev>
References: <128784@nixpkgs.nixlore.dev> <128784.rc661880486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128784#discussion_r663317910
X-GitHub-Login: khrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dprint/default.nix b/pkgs/development/tools/dprint/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-1DUGp+HiiY03fyZ+b8hNUBIfuQV5Z/gEcOxc/vG3YiA=";
> +  };
> +
> +  cargoSha256 = "sha256-twFXA8A+vP1n6IFJO78fKNs+FC2ui46rj1JmJ/eq3wc=";
> +
> +  # Tests fail because they expect a test WASM plugin. Tests already run for
> +  # every commit upstream on GitHub Actions

Hi, I've tried fixing this, but the tests [depend on the structure of the target directory too ](https://github.com/dprint/dprint/blob/d19785a19737058659f794bbcdbe4771d8dfdabf/crates/dprint/src/cli/run_cli.rs#L2436)
