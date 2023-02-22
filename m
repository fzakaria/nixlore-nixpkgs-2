From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Wed, 22 Feb 2023 18:50:46 +0000
Message-ID: <217684.rc1114811073@nixpkgs.nixlore.dev>
In-Reply-To: <217684.rc1114783737@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev> <217684.rc1114783737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#discussion_r1114811073
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkInputs = [
> +    pytest-httpx pytest-asyncio
> +  ];

> Please move these below `pythonImportsCheck`

I can do that, of course, but I've noticed that the majority of python modules don't have it in that order:

```
$ pwd
/home/dominikh/prj/nixpkgs/pkgs/development/python-modules

$ rg --count --multiline "[cC]heckInputs(.|\n)*pythonImportsCheck"  | wc -l
2266

$ rg --count --multiline "pythonImportsCheck(.|\n)*[cC]heckInputs"  | wc -l
133
```

Is this a recent change in preferred order?
