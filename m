From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frameioclient: add package to nixpkgs
Date: Fri, 26 Jun 2020 05:01:52 +0000
Message-ID: <91464.rc445968355@nixpkgs.nixlore.dev>
In-Reply-To: <91464.patch.8383e2638567@nixpkgs.nixlore.dev>
References: <91464@nixpkgs.nixlore.dev> <91464.patch.8383e2638567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91464#discussion_r445968355
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frameioclient/default.nix b/pkgs/development/python-modules/frameioclient/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "3ec2dd0be305a6249f365b23210ec8f554288752899bceae82c133264c720092";
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    urllib3
> +    importlib-metadata
> +  ];

according to https://github.com/Frameio/python-frameio-client/blob/9770f660a53541cd0790ffed4863b1bbb19c7a0c/setup.py#L29
```suggestion
  propagatedBuildInputs = [
    requests
    urllib3 ] ++ lib.optionals (pythonOlder "3.8") [
    importlib-metadata
  ];
```
