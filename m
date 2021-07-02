From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.parsedatetime: skip impure tests
Date: Fri, 02 Jul 2021 15:13:24 +0000
Message-ID: <128781.rc663084774@nixpkgs.nixlore.dev>
In-Reply-To: <128781.patch.862b82a6a696@nixpkgs.nixlore.dev>
References: <128781@nixpkgs.nixlore.dev> <128781.patch.862b82a6a696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128781#discussion_r663084774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedatetime/default.nix b/pkgs/development/python-modules/parsedatetime/default.nix
> @@ -17,13 +16,22 @@ buildPythonPackage rec {
> [...]
> +    # https://github.com/bear/parsedatetime/issues/263
> +    "testDate3ConfusedHourAndYear"
> +    # https://github.com/bear/parsedatetime/issues/215
> +    "testFloat"
> +  ];
> +  pythonImportChecks = [ "parsedatetime" ];
> +
>    propagatedBuildInputs = [ future ];

We usually put `propagatedBuildInputs` above `checkInputs`.
