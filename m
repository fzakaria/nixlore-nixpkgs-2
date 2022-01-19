From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: 2.1.0 -> 2.2.0
Date: Wed, 19 Jan 2022 11:15:14 +0000
Message-ID: <155222.rc787643516@nixpkgs.nixlore.dev>
In-Reply-To: <155222.patch.357a1d14817f@nixpkgs.nixlore.dev>
References: <155222@nixpkgs.nixlore.dev> <155222.patch.357a1d14817f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155222#discussion_r787643516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -2,26 +2,40 @@
> [...]
> -  # needs networking for some tests
> -  doCheck = false;
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +    # dns.exception.SyntaxError: protocol not found

If ``/etc/protocols`` is missing, than that can be fixed like this https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/eventlet/default.nix#L46-L48 (minus the ``/etc/resolve`` part.
