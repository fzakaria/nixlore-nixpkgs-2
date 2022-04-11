From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 11 Apr 2022 14:41:56 +0000
Message-ID: <119132.rc847406414@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc847241203@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc847241203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r847406414
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
> @@ -7,17 +7,17 @@
>  , git
>  , cmake
>  , nixosTests
> +, srcOverride ? null

Yeah, that would be a nice way to do it, but unfortunately `overrideAttrs` doesn't alter the `src` of the `js.nix`, so the two derivations will use different sources. So you could only change elixir related stuff this way.

The only other application of the pattern I know of is the mastodon package, which suffers from the same problem.

If you know of any way to pass the _overriden_ src to other modules, I'd gladly implement it.
