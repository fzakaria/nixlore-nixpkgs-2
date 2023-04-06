From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepl: init at 1.13.0
Date: Thu, 06 Apr 2023 23:57:03 +0000
Message-ID: <216937.rc1160342006@nixpkgs.nixlore.dev>
In-Reply-To: <216937.patch.01fbc66669f8@nixpkgs.nixlore.dev>
References: <216937@nixpkgs.nixlore.dev> <216937.patch.01fbc66669f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216937#discussion_r1160342006
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepl/default.nix b/pkgs/development/python-modules/deepl/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  # Requires internet access and an API key
> +  doCheck = false;
> +

In the absense of unit tests, maybe just try to see if the package can be imported to catch basic errors?

```suggestion

  pythonImportsCheck = [
    "deepl"
  ];

```
