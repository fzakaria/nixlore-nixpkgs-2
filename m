From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.teslajsonpy: init at 0.10.4
Date: Sun, 10 Jan 2021 22:55:44 +0000
Message-ID: <108985.rc554635655@nixpkgs.nixlore.dev>
In-Reply-To: <108985.patch.acdddc982db2@nixpkgs.nixlore.dev>
References: <108985@nixpkgs.nixlore.dev> <108985.patch.acdddc982db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108985#discussion_r554635655
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/teslajsonpy/default.nix b/pkgs/development/python-modules/teslajsonpy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    backoff
> +    wrapt
> +  ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  # Not all Home Assistant related check pass
> +  disabledTests = [ "test_values_on_init" ];

Looks like an issue with the mock data. Upstream doesn't seem to run a CI, so hard to tell if it is working for them. Maybe worth opening an upstream issue?
