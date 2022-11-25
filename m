From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 25 Nov 2022 09:20:30 +0000
Message-ID: <117126.rc1032160350@nixpkgs.nixlore.dev>
In-Reply-To: <117126@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1032160350
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon/mastodon-ext.nix b/nixos/tests/web-apps/mastodon/mastodon-ext.nix
> @@ -0,0 +1,253 @@
> [...]
> +          db = {
> +            type = "badger";
> +            dataSource = "/var/lib/step-ca/db";
> +          };
> +          authority = {
> +            provisioners = [
> +              {
> +                type = "ACME";

The CA node looks just like the CA node in the local-db test. We could remove this duplication by having a `generic.nix` test file that both tests import which contains all the joint settings. Then it's easier to see what actually changed.
