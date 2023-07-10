From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 10 Jul 2023 14:10:29 +0000
Message-ID: <238378.rc1258331154@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1257586097@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1257586097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1258331154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/omorfi/default.nix b/pkgs/applications/misc/omorfi/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    hfst-ospell
> +  ];
> +
> +  propagatedBuildInputs = [
> +    hfst
> +    python3Packages.hfst-python
> +    icu
> +  ];

> `hfst-python` is required to run some of the programs in `$out/bin` (at least `omorfi-vislcg.bash`)

Then those programs should rather be wrapped or patched to find those dependencies.



> Headers from `hfst` and `icu` are included in `omorfi`'s C++ headers.

Is there no .pc or cmake file which references those headers?
