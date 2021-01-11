From: "alandtse" <alandtse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.teslajsonpy: init at 0.10.4
Date: Mon, 11 Jan 2021 19:55:38 +0000
Message-ID: <108985.rc555300968@nixpkgs.nixlore.dev>
In-Reply-To: <108985.rc554635655@nixpkgs.nixlore.dev>
References: <108985@nixpkgs.nixlore.dev> <108985.rc554635655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108985#discussion_r555300968
X-GitHub-Login: alandtse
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

It's not in our CI but I just checked and it passes locally. It's also a simple dictionary lookup with mock data so I'm not sure how it could fail.  Is there a quick way to set up a NixOS test environment?
