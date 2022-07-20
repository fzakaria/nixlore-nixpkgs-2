From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findup: init at 1.0
Date: Wed, 20 Jul 2022 06:11:04 +0000
Message-ID: <154860.rc925209551@nixpkgs.nixlore.dev>
In-Reply-To: <154860.rc922882404@nixpkgs.nixlore.dev>
References: <154860@nixpkgs.nixlore.dev> <154860.rc922882404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154860#discussion_r925209551
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/findup/default.nix b/pkgs/tools/misc/findup/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "Search parent directories for sentinel files";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hiljusti ];
> +
> +    # Broken until Nix supports newer Mac, or Zig supports older Mac.
> +    # Nix supports macOS up to 10.12: https://github.com/NixOS/nixpkgs/issues/86299
> +    # Zig supports macOS 10.13 or newer: https://github.com/ziglang/zig/issues/5023#issuecomment-612763356
> +    broken = stdenv.hostPlatform.isDarwin;

Ahh thanks, I didn't know!
