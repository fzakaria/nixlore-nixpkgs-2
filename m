From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-rbw: add previously implicit dependency to rbw
Date: Sat, 29 Apr 2023 10:08:59 +0000
Message-ID: <228877.rc1181035502@nixpkgs.nixlore.dev>
In-Reply-To: <228877.rc1181022799@nixpkgs.nixlore.dev>
References: <228877@nixpkgs.nixlore.dev> <228877.rc1181022799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228877#discussion_r1181035502
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
> @@ -15,12 +15,17 @@ buildPythonApplication rec {
> [...]
>    ];
>  
>    propagatedBuildInputs = [ configargparse ];
>  
>    pythonImportsCheck = [ "rofi_rbw" ];
>  
> +  preFixup = ''
> +    wrapProgram $out/bin/rofi-rbw --prefix PATH : ${lib.makeBinPath [ rbw ]}

Good point, fixed, thanks!
