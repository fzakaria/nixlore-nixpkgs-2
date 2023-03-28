From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corrscope: 0.8.0 -> 0.8.1
Date: Tue, 28 Mar 2023 15:24:19 +0000
Message-ID: <193339.rc1150796825@nixpkgs.nixlore.dev>
In-Reply-To: <193339.rc1150309074@nixpkgs.nixlore.dev>
References: <193339@nixpkgs.nixlore.dev> <193339.rc1150309074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193339#discussion_r1150796825
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
> @@ -56,6 +59,12 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
>      )
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = corrscope;
> +    # Tries writing to $HOME/.local/share/corrscope
> +    command = "env XDG_DATA_HOME=$TMPDIR ${lib.getExe corrscope} --version";

aarch64-darwin's taking its time as usual, but seems fixed on x86_64-darwin.

EDIT: Also passing on aarch64-darwin now.
