From: "ahbk" <ahbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Fri, 20 Oct 2023 20:45:28 +0000
Message-ID: <260962.rc1367470731@nixpkgs.nixlore.dev>
In-Reply-To: <260962.rc1367304747@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.rc1367304747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1367470731
X-GitHub-Login: ahbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,199 @@
> [...]
> +          description = mdDoc "Hostname alias(es).";
> +          type = either str (listOf str);
> +        };
> +      };
> +    in
> +    {
> +      enable = mkEnableOption (mdDoc ''
> +        synchronise your machine's IP address with a dynamic DNS provider using inadyn.

Should I open a new PR or can I join this one? I removed a great deal of options and simplified the config file rendering. OP had some neat tricks to accomodate the somewhat nested config structure, but I'm not sure it's necessary for such a simple module when include is available.
https://github.com/ahbk/my-nixos/blob/master/inadyn/default.nix
