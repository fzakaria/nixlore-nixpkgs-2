From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.celery-singleton: enable redis tests
Date: Thu, 12 Oct 2023 15:57:01 +0000
Message-ID: <259045.rc1357041133@nixpkgs.nixlore.dev>
In-Reply-To: <259045.patch.9f8a5c59cc89@nixpkgs.nixlore.dev>
References: <259045@nixpkgs.nixlore.dev> <259045.patch.9f8a5c59cc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259045#discussion_r1357041133
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/celery-singleton/default.nix b/pkgs/development/python-modules/celery-singleton/default.nix
> @@ -54,15 +55,14 @@ buildPythonPackage rec {
> [...]
> +  preCheck = ''
> +    ${redisServer}/bin/redis-server &
> +    REDIS_PID=$!
> +  '';
> +
> +  postCheck = ''
> +    kill $REDIS_PID
> +  '';

```suggestion
  '';

  __darwinAllowLocalNetworking = true;
```
We need this for the darwin test.
https://github.com/NixOS/nixpkgs/pull/259045/checks?check_run_id=17564080121
