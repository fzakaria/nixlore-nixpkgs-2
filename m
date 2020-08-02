From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.async-upnp-client: init at 0.14.14
Date: Sun, 02 Aug 2020 01:06:59 +0000
Message-ID: <94487.rc464016697@nixpkgs.nixlore.dev>
In-Reply-To: <94487.patch.1abc77a177c1@nixpkgs.nixlore.dev>
References: <94487@nixpkgs.nixlore.dev> <94487.patch.1abc77a177c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94487#discussion_r464016697
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-upnp-client/default.nix b/pkgs/development/python-modules/async-upnp-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkInputs = [
> +    pytest
> +    pytest-asyncio
> +    pytestcov
> +  ];
> +
> +  checkPhase = ''
> +    py.test --cov=async_upnp_client --cov-report=term

coverage is great to run upstream, but doesn't provide a lot of value for asserting package validity. However, these are cheap to run, so I don't mind including them.

Personally, I wouldn't worry about enabling code coverage for nixpkgs :).
