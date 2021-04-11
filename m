From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urwid-readline: 0.12 -> 0.13
Date: Sun, 11 Apr 2021 22:17:05 +0000
Message-ID: <118888.rc611253365@nixpkgs.nixlore.dev>
In-Reply-To: <118888.rc610476061@nixpkgs.nixlore.dev>
References: <118888@nixpkgs.nixlore.dev> <118888.rc610476061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118888#discussion_r611253365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zulip/default.nix b/pkgs/development/python-modules/zulip/default.nix
> @@ -26,12 +29,22 @@ buildPythonPackage rec {
>      requests
>      matrix-client
>      distro
> +
> +    # from requests[security]
> +    cryptography
> +    pyopenssl

If anything we could add those packages to requests' `propagatedBuildInputs`.
But I don't see what's wrong with doing it for every package. Requests is used a lot so it's advantageous if it has a smaller closure size.
