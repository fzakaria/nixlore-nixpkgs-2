From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Wed, 04 Jan 2023 21:33:05 +0000
Message-ID: <208939.rc1061900011@nixpkgs.nixlore.dev>
In-Reply-To: <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1061900011
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    matplotlib
> +    orange-canvas-core
> +    pyqt5
> +    pyqtgraph
> +    typing-extensions
> +  ];

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    appnope
  ];
```

Needed on darwin.
