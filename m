From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Wed, 07 Oct 2020 12:12:10 +0000
Message-ID: <93450.rc500960871@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r500960871
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mediatomb.nix b/nixos/tests/mediatomb.nix
> @@ -0,0 +1,81 @@
> [...]
> +    page = client.succeed(f"curl --fail http://serverMediatomb:{port}/")
> +    assert "MediaTomb" in page and "Gerbera" not in page
> +    serverMediatomb.shutdown()
> +
> +    port = 49152
> +    serverGerbera.succeed("mkdir -p /var/lib/mediatomb/{pictures,audio}")
> +    serverGerbera.succeed("chown -R mediatomb:mediatomb /var/lib/mediatomb")
> +    # service running gerbera fails the first time claiming something is already bound

This is probably since both services want to bind to udp 1900, which is not configurable.
