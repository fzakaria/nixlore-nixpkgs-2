From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-neb: secret support
Date: Fri, 25 Jun 2021 16:17:52 +0000
Message-ID: <127767.rc658885794@nixpkgs.nixlore.dev>
In-Reply-To: <127767.patch.34d1c55580cb@nixpkgs.nixlore.dev>
References: <127767@nixpkgs.nixlore.dev> <127767.patch.34d1c55580cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127767#discussion_r658885794
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/go-neb.nix b/nixos/tests/go-neb.nix
> @@ -34,10 +35,9 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
>      server.wait_until_succeeds(
> -        "curl -fL http://localhost:4050/services/hooks/d2lraXBlZGlhX3NlcnZpY2U"
> -    )
> -    server.wait_until_succeeds(
> -        "journalctl -eu go-neb -o cat | grep -q service_id=wikipedia_service"
> +        "curl -fL http://localhost:4050/services/hooks/d2lraXBlZGlhX3NlcnZpY2U",
> +        "journalctl -eu go-neb -o cat | grep -q service_id=wikipedia_service",
> +        "grep -q changeme /var/run/go-neb/config.toml",

TypeError: wait_until_succeeds() takes 2 positional arguments but 4 were given
