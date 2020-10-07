From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Wed, 07 Oct 2020 19:26:13 +0000
Message-ID: <93450.rc501256694@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc500960871@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc500960871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r501256694
X-GitHub-Login: ardumont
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

> Anyway, I tried to remove that workaround and it seems to work without it... ¯_(ツ)_/¯

No (i'm tired it seems)... I only removed the `sleep 2` instruction, not the workaround (`systemctl restart mediatomb`)  and it still works without it.
Removing the workaround and then, back to square one with failure
