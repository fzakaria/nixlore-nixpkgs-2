From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Mon, 01 Nov 2021 11:34:31 +0000
Message-ID: <135778.rc740145278@nixpkgs.nixlore.dev>
In-Reply-To: <135778.rc713319705@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.rc713319705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r740145278
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "apollographql";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0vmm35b9d7xw160pn797z78vj8jaav0qb6dw7n4ld8ssj076dsrh";
> +  };
> +
> +  nativeBuildInputs = [ perl pkg-config ];
> +  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;

I don't think `Security` is imported at this point, so this suggestion fails with `undefined variable Security`
