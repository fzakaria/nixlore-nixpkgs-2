From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 06 Dec 2022 15:13:44 +0000
Message-ID: <117126.rc1041103725@nixpkgs.nixlore.dev>
In-Reply-To: <117126.patch.3479b8718269@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.patch.3479b8718269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1041103725
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon/script.nix b/nixos/tests/web-apps/mastodon/script.nix
> @@ -0,0 +1,54 @@
> [...]
> +  server.succeed("mastodon-tootctl accounts delete bob")
> +
> +  # Manage IP access
> +  server.succeed("mastodon-tootctl ip_blocks add 192.168.0.0/16 --severity=no_access")
> +  server.succeed("mastodon-tootctl ip_blocks export' | grep '192.168.0.0/16")
> +  server.fail("mastodon-tootctl ip_blocks export' | grep '172.16.0.0/16")
> +  client.fail("curl --fail https://mastodon.local/about")
> +  server.succeed(mastodon-tootctl ip_blocks remove 192.168.0.0/16")

```suggestion
  server.succeed("mastodon-tootctl ip_blocks remove 192.168.0.0/16")
```
This makes the test fail currently
