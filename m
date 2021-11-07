From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonschema: 3.2.0 -> 4.2.1
Date: Sun, 07 Nov 2021 16:05:32 +0000
Message-ID: <144982.rc744280457@nixpkgs.nixlore.dev>
In-Reply-To: <144982.patch.58f1c3bd65b1@nixpkgs.nixlore.dev>
References: <144982@nixpkgs.nixlore.dev> <144982.patch.58f1c3bd65b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144982#discussion_r744280457
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
> @@ -1,28 +1,42 @@
> [...]
> +
> +  checkInputs = [
> +    nose
> +    pyperf
> +  ];
>  
>    # zope namespace collides on py27
>    doCheck = !isPy27;

This should be removed and `disabled = pythonOlder "3.7";` set. The min. [supported Python release is 3.7](https://github.com/Julian/jsonschema/blob/main/setup.cfg#L29).
