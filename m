From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errbot: 6.1.7 -> 6.1.9
Date: Sat, 15 Jul 2023 10:24:46 +0000
Message-ID: <243575.rc1264381282@nixpkgs.nixlore.dev>
In-Reply-To: <243575.patch.7e2c738a2ea9@nixpkgs.nixlore.dev>
References: <243575@nixpkgs.nixlore.dev> <243575.patch.7e2c738a2ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243575#discussion_r1264381282
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/errbot/default.nix b/pkgs/applications/networking/errbot/default.nix
> @@ -49,18 +48,20 @@ in python3.pkgs.buildPythonApplication rec {
>      pytestCheckHook
>    ];
>  
> -  # Slack backend test has an import issue
> +  # errbot-backend-slackv3 has not been packaged
>    pytestFlagsArray = [ "--ignore=tests/backend_tests/slack_test.py" ];

I think this can just be:
```
disabledTestPaths = [
  "tests/backend_tests/slack_test.py"
];
```
