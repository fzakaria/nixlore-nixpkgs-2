From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chrome-remote-desktop: init at unstable-2022-02-03
Date: Thu, 03 Feb 2022 10:01:19 +0000
Message-ID: <157962.rc798398327@nixpkgs.nixlore.dev>
In-Reply-To: <157962.patch.a0de3c6cad59@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev> <157962.patch.a0de3c6cad59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962#discussion_r798398327
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/chrome-remote-desktop.nix b/nixos/modules/services/networking/chrome-remote-desktop.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    nixpkgs.overlays = [(final: prev: {
> +      chrome-remote-desktop_final = final.chrome-remote-desktop.override {
> +        enableNewSession = cfg.newSession;
> +      };
> +    })];

You should not need an overlay, you can just define it as a variable in the let binding at the top. (Does not even need to be wrapped in conditional since Nix is a lazy language.)
