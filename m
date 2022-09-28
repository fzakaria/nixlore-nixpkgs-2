From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.elastic-transport: init at 8.4.0; python3Packages.elasticsearch: 7.16.3 -> 8.4.2
Date: Wed, 28 Sep 2022 21:58:55 +0000
Message-ID: <192340.rc982895886@nixpkgs.nixlore.dev>
In-Reply-To: <192340.rc982766325@nixpkgs.nixlore.dev>
References: <192340@nixpkgs.nixlore.dev> <192340.rc982766325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192340#discussion_r982895886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elasticsearch/default.nix b/pkgs/development/python-modules/elasticsearch/default.nix
> @@ -1,29 +1,78 @@
> [...]
> +  checkInputs = [
> +    numpy
> +    pandas
> +    pytest-asyncio
> +    pytestCheckHook
> +    python-dateutil
> +    pyyaml
> +  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);

There is some fallback code in lib https://github.com/NixOS/nixpkgs/blob/master/lib/attrsets.nix#L194
