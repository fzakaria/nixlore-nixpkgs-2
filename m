From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: init at 0.4.13
Date: Mon, 24 Oct 2022 02:34:12 +0000
Message-ID: <185183.rc1002837925@nixpkgs.nixlore.dev>
In-Reply-To: <185183.rc1002818140@nixpkgs.nixlore.dev>
References: <185183@nixpkgs.nixlore.dev> <185183.rc1002818140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185183#discussion_r1002837925
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    rm tests/test.rs
> +  '';
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +  buildInputs = [ libllvm ];

Yeah, looks like libllvm was never required, at least on 0.4.13.

@DieracDelta Do you remember why you added it, out of curiosity?
