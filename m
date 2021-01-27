From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jiten: init at 1.0.0
Date: Wed, 27 Jan 2021 08:49:33 +0000
Message-ID: <110900.rc565126100@nixpkgs.nixlore.dev>
In-Reply-To: <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
References: <110900@nixpkgs.nixlore.dev> <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110900#discussion_r565126100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jiten/default.nix b/pkgs/applications/misc/jiten/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  patchPhase = ''
> +    patchShebangs bin/jiten
> +    sed -i 's!/bin/bash!'"$(command -v bash)"'!' Makefile jiten/res/jmdict/Makefile
> +  '';
> +  postFixup = ''
> +    wrapProgram $out/bin/jiten --prefix PATH : ${lib.makeBinPath [ python3 rlwrap ]} \
> +                               --prefix PYTHONPATH : "$program_PYTHONPATH"
> +  '';

```suggestion
  propagatedBuildInputs = with python3Packages; [ click flask python3 rlwrap ];

  JITEN_VERSION = version;  # override `git describe`
  JITEN_ANDROID = "yes";    # build & package *.sqlite3

  postPatch = ''
    patchShebangs bin/jiten
    sed -i 's!/bin/bash!'"$(command -v bash)"'!' Makefile jiten/res/jmdict/Makefile
  '';

  postFixup = ''
    wrapProgram $out/bin/jiten \
      --prefix PATH : ${lib.makeBinPath [ python3 rlwrap ]} \
      --prefix PYTHONPATH : "$program_PYTHONPATH"
  '';

```

Can we export the variables in preBuild?
