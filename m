From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.websockets: disable time-sentitive test
Date: Mon, 07 Feb 2022 19:51:30 +0000
Message-ID: <158502.rc801005799@nixpkgs.nixlore.dev>
In-Reply-To: <158502.patch.fc16324ace60@nixpkgs.nixlore.dev>
References: <158502@nixpkgs.nixlore.dev> <158502.patch.fc16324ace60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158502#discussion_r801005799
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
> @@ -23,11 +23,25 @@ buildPythonPackage rec {
> [...]
> +             test_keepalive_ping_stops_when_connection_closing \
> +             test_keepalive_ping_does_not_crash_when_connection_lost \
> +             test_keepalive_ping \
> +             test_keepalive_ping_not_acknowledged_closes_connection \
> +             test_keepalive_ping_with_no_ping_timeout \
> +      ; do
> +      sed -i "s/def $t(/def skip_$t(/" tests/legacy/test_protocol.py
> +    done

since this uses unittest suites, we could just use the pytestCheckHook, and use its `disableTests`
