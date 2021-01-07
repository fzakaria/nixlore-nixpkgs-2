From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tumpa: init at 0.1.1
Date: Thu, 07 Jan 2021 13:36:00 +0000
Message-ID: <108522.rc553330140@nixpkgs.nixlore.dev>
In-Reply-To: <108522.patch.e149a5c90cfe@nixpkgs.nixlore.dev>
References: <108522@nixpkgs.nixlore.dev> <108522.patch.e149a5c90cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108522#discussion_r553330140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/johnnycanencrypt/default.nix b/pkgs/development/python-modules/johnnycanencrypt/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  '';
> +
> +  preCheck = ''
> +    export TESTDIR=$(mktemp -d)
> +    cp -r tests/ $TESTDIR
> +    pushd $TESTDIR
> +  '';
> +  postCheck = "popd";

```suggestion
  '';

  postCheck = ''
    popd
  '';
```
