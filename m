From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Sun, 14 Mar 2021 11:36:10 +0000
Message-ID: <116005.rc593886020@nixpkgs.nixlore.dev>
In-Reply-To: <116005.patch.c3cdab8fa03f@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev> <116005.patch.c3cdab8fa03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#discussion_r593886020
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    install -Dm 444 data/mat2.svg -t "$out/share/icons/hicolor/scalable/apps"
> +    install -Dm 444 doc/mat2.1 -t "$out/share/man/man1"
> +    install -Dm 444 nautilus/mat2.py -t "$out/share/nautilus-python/extensions"
> +    buildPythonPath "$out $pythonPath"
> +    patchPythonScript "$out/share/nautilus-python/extensions/mat2.py"

@FRidh Is there a better way to patch `sys.path` without creating a bash wrapper?
