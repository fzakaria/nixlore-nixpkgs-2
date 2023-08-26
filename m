From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azmq: init at unstable-2023-03-23
Date: Sat, 26 Aug 2023 20:48:15 +0000
Message-ID: <250002.rc1306564120@nixpkgs.nixlore.dev>
In-Reply-To: <250002.rc1306497966@nixpkgs.nixlore.dev>
References: <250002@nixpkgs.nixlore.dev> <250002.rc1306497966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250002#discussion_r1306564120
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azmq/default.nix b/pkgs/development/libraries/azmq/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "zeromq";
> +    repo = "azmq";
> +    rev = "2c1adac46bced4eb74ed9be7c74563bb113eaacf";
> +    hash = "sha256-4o1CHlg9kociIL6QN/kU2cojPvFRhtjFmKIAz0dapUM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    catch2

catch2 is used to compile tests regardless of them being enabled or not with `doCheck`. Moving it to `checkInputs` will break building on aarch64 Linux.
