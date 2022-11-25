From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 25 Nov 2022 09:08:54 +0000
Message-ID: <117126.rc1032150228@nixpkgs.nixlore.dev>
In-Reply-To: <117126.patch.883a56c0cc44@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.patch.883a56c0cc44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1032150228
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon/default.nix b/nixos/tests/web-apps/mastodon/default.nix
> @@ -0,0 +1,5 @@
> +{ system ? builtins.currentSystem, handleTestOn }:
> +{
> +  mastodon-standart = handleTestOn [ "x86_64-linux" "i686-linux" "aarch64-linux" ] ./mastodon-std.nix { inherit system; };
> +  mastodon-extended = handleTestOn [ "x86_64-linux" "i686-linux" "aarch64-linux" ] ./mastodon-ext.nix { inherit system; };

```suggestion
  remote-postgresql = handleTestOn [ "x86_64-linux" "i686-linux" "aarch64-linux" ] ./remote-postgresql.nix { inherit system; };
```
