From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tubes: init at 0.2.0
Date: Sat, 07 Aug 2021 13:36:56 +0000
Message-ID: <132944.rc684634099@nixpkgs.nixlore.dev>
In-Reply-To: <132944.rc684617329@nixpkgs.nixlore.dev>
References: <132944@nixpkgs.nixlore.dev> <132944.rc684617329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132944#discussion_r684634099
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tubes/default.nix b/pkgs/development/python-modules/tubes/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256:0sg1gg2002h1xsgxigznr1zk1skwmhss72dzk6iysb9k9kdgymcd";
> +  };
> +
> +  propagatedBuildInputs = [ characteristic six twisted ];
> +
> +  checkInputs = [ twisted ];
> +

I thought this should be the case but when I leave twisted out of checkInputs the build fails:

```
running install tests
/nix/store/b39yxip6di5gq3q8513hfvmhfwz4yq77-stdenv-linux/setup: line 1315: trial: command not found
```
