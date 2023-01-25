From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chrome-remote-desktop: init at unstable-2022-02-03
Date: Wed, 25 Jan 2023 22:54:42 +0000
Message-ID: <157962.rc1087266502@nixpkgs.nixlore.dev>
In-Reply-To: <157962.patch.97198da17c3a@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev> <157962.patch.97198da17c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962#discussion_r1087266502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix b/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir $out/bin
> +    makeWrapper $out/opt/google/chrome-remote-desktop/chrome-remote-desktop $out/bin/chrome-remote-desktop
> +  '';
> +
> +  replacePrefix = "/opt/google/chrome-remote-desktop";
> +  replaceTarget = "/run/current-system/sw/bin/./././";

Mangling nix variable to bash ones is not that great.
