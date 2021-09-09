From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oha: init at 0.4.6
Date: Thu, 09 Sep 2021 15:04:53 +0000
Message-ID: <137183.rc705435996@nixpkgs.nixlore.dev>
In-Reply-To: <137183.rc705390159@nixpkgs.nixlore.dev>
References: <137183@nixpkgs.nixlore.dev> <137183.rc705390159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137183#discussion_r705435996
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oha/default.nix b/pkgs/tools/networking/oha/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cargoSha256 = "1nx2lvbjflsjma5q9ck6vq499hf75w91i4h8wlzr83wqk37i7rhc";
> +
> +  nativeBuildInputs = lib.optional stdenv.isLinux pkg-config;
> +
> +  buildInputs = lib.optional stdenv.isLinux openssl
> +    ++ lib.optional stdenv.isDarwin Security;
> +
> +  # tests don't work inside the sandbox

[this mutex](https://github.com/hatoo/oha/blob/v0.4.6/tests/tests.rs#L6) consistently gets poisoned inside the sandbox and works otherwise. i don't know what is causing the issue but i'm sure it has something to do with sandboxing
