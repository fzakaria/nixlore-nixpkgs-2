From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.7.3 -> 1.8.0rc5
Date: Sat, 16 Apr 2022 05:41:17 +0000
Message-ID: <165328.rc851589670@nixpkgs.nixlore.dev>
In-Reply-To: <165328.rc851575028@nixpkgs.nixlore.dev>
References: <165328@nixpkgs.nixlore.dev> <165328.rc851575028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165328#discussion_r851589670
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -9,174 +9,26 @@
> [...]
> +               ];
> +               disabledTestPaths = [
> +                 # Don't test integrations
> +                 "tests/integrations"
> +                 # test crashes on aarch64
> +                 "tests/test_transport.py"
> +               ];
> +             });

Sentry-sdk builds without issues on x86_64 and aarch64.

When building octoprint, these tests fail. I have no clue why that is. Something must be different. I just don't know what. There shouldn't be anything different, since this derivation now uses a vanilla python3 environment without any other package version overrides..
I had to disable the tests before, too. But I figured it had to do with the many version overrides in this derivation. `sentry-sdk` and `azure-core` are the only packages which still needs tests disabled.
