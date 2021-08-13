From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] discourse: 2.7.5 -> 2.7.7, plugin updates and fixes
Date: Fri, 13 Aug 2021 15:23:35 +0000
Message-ID: <133611.rc688597073@nixpkgs.nixlore.dev>
In-Reply-To: <133611.patch.04e6b03fa916@nixpkgs.nixlore.dev>
References: <133611@nixpkgs.nixlore.dev> <133611.patch.04e6b03fa916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133611#discussion_r688597073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -294,7 +303,7 @@ let
>        enabledPlugins = plugins;
>        plugins = callPackage ./plugins/all-plugins.nix { inherit mkDiscoursePlugin; };
>        ruby = rubyEnv.wrappedRuby;
> -      tests = nixosTests.discourse;
> +      tests = import ../../../../nixos/tests/discourse.nix { pkg = pkgs.discourse.override args; };

```suggestion
      tests = import ../../../../nixos/tests/discourse.nix { package = pkgs.discourse.override args; };
```
