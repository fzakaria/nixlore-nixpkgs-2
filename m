From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyradio: add requests and dnspython modules
Date: Sat, 19 Feb 2022 19:33:28 +0000
Message-ID: <151584.rc810529255@nixpkgs.nixlore.dev>
In-Reply-To: <151584.patch.920bc25c94a8@nixpkgs.nixlore.dev>
References: <151584@nixpkgs.nixlore.dev> <151584.patch.920bc25c94a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151584#discussion_r810529255
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pyradio/default.nix b/pkgs/applications/audio/pyradio/default.nix
> @@ -11,6 +11,15 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  propagatedBuildInputs = with python3Packages; [
> +    dnspython
> +    requests
> +  ];
> +
> +  prePatch = ''
> +    sed -i 's/distro = None/distro = NixOS/' pyradio/config

Note that not all usage of nixpkgs is on NixOS.
This could feel weird for someone using nix+nixpkgs on another Linux or on Darwin.

Maybe `distro = nixpkgs` is more appropriate? Maybe @contrun has an opinion on this.
