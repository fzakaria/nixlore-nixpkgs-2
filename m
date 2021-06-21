From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm3: init at 0.5.0
Date: Mon, 21 Jun 2021 18:28:23 +0000
Message-ID: <127687.rc655612624@nixpkgs.nixlore.dev>
In-Reply-To: <127687.patch.b23217f3b202@nixpkgs.nixlore.dev>
References: <127687@nixpkgs.nixlore.dev> <127687.patch.b23217f3b202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127687#discussion_r655612624
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasm3/default.nix b/pkgs/development/interpreters/wasm3/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wasm3";
> +    repo = "wasm3";
> +    rev = "v${version}";
> +    sha256 = "07zzmk776j8ydyxhrnnjiscbhhmz182a62r6aix6kfk5kq2cwia2";
> +  };
> +
> +  # https://github.com/vshymanskyy/uvwasi is fetched by the build script.

The `uvwasi` source should be declared. We can disable it with `-DBUILD_WASI=simple` flag. `nodejs` already bundles it.
