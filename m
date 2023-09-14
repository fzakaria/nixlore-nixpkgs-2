From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Thu, 14 Sep 2023 17:00:09 +0000
Message-ID: <227869.rc1326277371@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.5e3fc68fd4a4@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.5e3fc68fd4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1326277371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq/default.nix b/pkgs/development/python-modules/dramatiq/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    ];
> +    watch = [
> +      watchdog
> +      watchdog-gevent
> +    ];
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook pytest-cov pytest-benchmark pika redis pylibmc ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook pika redis pylibmc ];
```
we don't want to waste resources with benchmarking
