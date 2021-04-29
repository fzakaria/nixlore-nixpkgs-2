From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Thu, 29 Apr 2021 23:01:45 +0000
Message-ID: <115189.rc623455990@nixpkgs.nixlore.dev>
In-Reply-To: <115189.patch.c48af0327157@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev> <115189.patch.c48af0327157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#discussion_r623455990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
> @@ -50,7 +65,20 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
> +  disabledTests = [
> +    # touches network
> +    "test_connect_wrapper"
> +    # time dependent and flaky
> +    "test_transfer_monitor_callbacks"
> +  ];

```suggestion

  pythonImportsCheck = [ "nio" ];

```
