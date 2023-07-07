From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Fri, 07 Jul 2023 05:51:57 +0000
Message-ID: <242009.rc1255275913@nixpkgs.nixlore.dev>
In-Reply-To: <242009.patch.76917ca3ae8f@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev> <242009.patch.76917ca3ae8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#discussion_r1255275913
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -69,6 +70,13 @@ let
>        Session = autoLoginSessionName;
>        Relogin = cfg.autoLogin.relogin;
>      };
> +  } // lib.optionalAttrs cfg.enableKwinWayland {

It should probably merge subattrs instead as it currently replaces the content of General and Wayland groups completely
