From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slack-bolt: init at 1.16.1
Date: Wed, 04 Jan 2023 15:39:31 +0000
Message-ID: <208906.rc1061614416@nixpkgs.nixlore.dev>
In-Reply-To: <208906.patch.e35d6ad9e2ad@nixpkgs.nixlore.dev>
References: <208906@nixpkgs.nixlore.dev> <208906.patch.e35d6ad9e2ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208906#discussion_r1061614416
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slack-bolt/default.nix b/pkgs/development/python-modules/slack-bolt/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    owner = "slackapi";
> +    repo = "bolt-python";
> +    rev = "v${version}";
> +    sha256 = "sha256-xzEsTx+44ae++WxArxO2rhCsot+ELuhc0aZ44MXY0c4=";
> +  };
> +
> +  propagatedBuildInputs = [ slack-sdk ];
> +

Use `optional-dependencies` for extra requirements.

```suggestion

  passthru.optional-dependencies = {
    async = [
      aiohttp
      websockets
    ];
   adapter  = [
      boto3
      ...
    ];
  };

```

And then for the check inputs: 

```nix
  checkInputs = [
    pytestCheckHook
    ...
  ] ++ passthru.optional-dependencies.adapter;
```
