From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.7.3 -> 1.8.0rc5
Date: Sat, 16 Apr 2022 02:28:50 +0000
Message-ID: <165328.rc851575028@nixpkgs.nixlore.dev>
In-Reply-To: <165328.patch.d9b210878de0@nixpkgs.nixlore.dev>
References: <165328@nixpkgs.nixlore.dev> <165328.patch.d9b210878de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165328#discussion_r851575028
X-GitHub-Login: mweinelt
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

Any reason these modifications are not done on the sentry-sdk package itself, but in an override?
