From: "wez" <wez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: initial package
Date: Mon, 23 Nov 2020 21:17:23 +0000
Message-ID: <104704.rc529001243@nixpkgs.nixlore.dev>
In-Reply-To: <104704.patch.9957c0e18aba@nixpkgs.nixlore.dev>
References: <104704@nixpkgs.nixlore.dev> <104704.patch.9957c0e18aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104704#discussion_r529001243
X-GitHub-Login: wez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    openssl.dev
> +    perl
> +  ];
> +
> +  buildInputs = runtimeDeps;
> +
> +  installPhase = ''
> +    for artifact in wezterm wezterm-gui wezterm-mux-server strip-ansi-escapes; do

I don't know how/if all these translate to nixos, but if you look at the rpm spec generation here:

https://github.com/wez/wezterm/blob/master/ci/deploy.sh#L84-L106

there are a couple of additional artifacts to deploy for linux:

* The `.desktop` file and icon
* The `/etc/profile.d` shell integration scripts
