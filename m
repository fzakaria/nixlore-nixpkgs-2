From: "rprospero" <rprospero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.unittest-xml-reporting: enable tests, adopt
Date: Fri, 20 May 2022 14:50:55 +0000
Message-ID: <173587.rc878240480@nixpkgs.nixlore.dev>
In-Reply-To: <173587.patch.3d060814cb7c@nixpkgs.nixlore.dev>
References: <173587@nixpkgs.nixlore.dev> <173587.patch.3d060814cb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173587#discussion_r878240480
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unittest-xml-reporting/default.nix b/pkgs/development/python-modules/unittest-xml-reporting/default.nix
> @@ -1,26 +1,37 @@
> [...]
> -    six
>    ];
>  
> -  # The tarball from Pypi doesn't actually contain the unit tests
> -  doCheck = false;
> +  checkInputs = [
> +    pytestCheckHook
> +  ];

Now the we have all the code, no reason not to run the tests.
