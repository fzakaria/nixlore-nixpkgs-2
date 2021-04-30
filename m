From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Fri, 30 Apr 2021 14:37:32 +0000
Message-ID: <115189.rc623927737@nixpkgs.nixlore.dev>
In-Reply-To: <115189.rc623455990@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev> <115189.rc623455990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#discussion_r623927737
X-GitHub-Login: symphorien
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

Oh one can have both normal checks and pythonImportsCheck? TIL
