From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Wed, 29 Jun 2022 18:02:06 +0000
Message-ID: <179522.rc910256793@nixpkgs.nixlore.dev>
In-Reply-To: <179522.rc909385304@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.rc909385304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r910256793
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -13,31 +17,39 @@ buildGo118Module rec {
> [...]
> +    make install INSTALL_DIR=$out/bin
> +    runHook postInstall
>    '';
>  
>    postInstall = ''
>      wrapProgram $out/bin/colima \
> -      --prefix PATH : ${lib.makeBinPath [ lima ]}
> +      --prefix PATH : ${lib.makeBinPath [ lima-unwrapped qemu ]}

@06kellyjac Thank you for the detailed answer:
What I don't yet fully understand is this line:
`--prefix PATH : ${lib.makeBinPath ([ lima.passthru.lima-unwrapped ] ++ lima.passthru.wrapperPackages)}`
Where are ` lima.passthru.lima-unwrapped` and `lima.passthru.wrapperPackages` packages defined?
