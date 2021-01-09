From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Sat, 09 Jan 2021 22:45:24 +0000
Message-ID: <105709.rc554481998@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.ddeec821fb18@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.ddeec821fb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r554481998
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xc-fasm/default.nix b/pkgs/development/python-modules/xc-fasm/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    symbiflow-fasm
> +    textx
> +  ];
> +
> +  # Pip will check for and then install missing dependecies.
> +  # Because some of them are installed from git, it will try
> +  # to download them even if they're present in buildInputs.
> +  pipInstallFlags = [ "--no-deps" ];

do you mind adding a `pythonImportsCheck` as a sanity check?

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
