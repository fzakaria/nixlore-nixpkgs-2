From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urwid-readline: 0.12 -> 0.13
Date: Fri, 09 Apr 2021 09:16:39 +0000
Message-ID: <118888.rc610476061@nixpkgs.nixlore.dev>
In-Reply-To: <118888.patch.1b0c015b9104@nixpkgs.nixlore.dev>
References: <118888@nixpkgs.nixlore.dev> <118888.patch.1b0c015b9104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118888#discussion_r610476061
X-GitHub-Login: SuperSandro2000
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

Normally such dependencies belong into requests but it is a more widely used package so it could create dependency loops and blow up the size of the package. @jonringer what do you think is the best solution here?
