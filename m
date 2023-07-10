From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.annotated-types: init at 0.5.0
Date: Mon, 10 Jul 2023 02:12:42 +0000
Message-ID: <242542.rc1257646145@nixpkgs.nixlore.dev>
In-Reply-To: <242542.patch.495b199f8fb3@nixpkgs.nixlore.dev>
References: <242542@nixpkgs.nixlore.dev> <242542.patch.495b199f8fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242542#discussion_r1257646145
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/annotated-types/default.nix b/pkgs/development/python-modules/annotated-types/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-zCsWfJ8BQuov8FN+hlm9XBKWAAQ/KHPK/x024A8k2kE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [
```
https://github.com/annotated-types/annotated-types/blob/0ad1bd8ea0323f270e5bb69f62235246ff80789e/pyproject.toml#L32
