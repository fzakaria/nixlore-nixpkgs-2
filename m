From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kdeApplications: 20.08.1 -> 20.08.2
Date: Thu, 29 Oct 2020 05:31:14 +0000
Message-ID: <101906.rc513985932@nixpkgs.nixlore.dev>
In-Reply-To: <101906.rc513443759@nixpkgs.nixlore.dev>
References: <101906@nixpkgs.nixlore.dev> <101906.rc513443759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101906#discussion_r513985932
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdeconnect-kde.nix b/pkgs/applications/kde/kdeconnect-kde.nix
> @@ -44,39 +37,36 @@ mkDerivation rec {
> [...]
> -    kio
>    ];
>  
> -  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools makeWrapper ];
>  
>    postInstall = ''
>      wrapProgram $out/libexec/kdeconnectd --prefix PATH : ${lib.makeBinPath [ sshfs ]}

Good point, done.
