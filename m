From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Sat, 11 Dec 2021 22:49:32 +0000
Message-ID: <146969.rc767201687@nixpkgs.nixlore.dev>
In-Reply-To: <146969.rc767186212@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev> <146969.rc767186212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#discussion_r767201687
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -141,6 +142,10 @@ in
>          };
>        };
>  
> +      security.apparmor.includes."tunables/global" = ''

Other things don’t really need it because the include in Podman’s policy itself works fine (as AA uses the proper load path), it’s just that Podman (and most other container tools, as they all roughly share this same code) *also* does its own lookup based on a hard-coded path. An alternative would be to patch Podman to do that differently, either in Nixpkgs or, ideally, upstream, but that has its own hurdles.

The relevant bit in Podman is in [this code](https://github.com/containers/podman/blob/main/vendor/github.com/containers/common/pkg/apparmor/apparmor_linux.go#L52-L60).

I’m definitely open to whatever solution is thought best here.
