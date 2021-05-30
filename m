From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sun, 30 May 2021 09:08:39 +0000
Message-ID: <113244.rc642045492@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc636408946@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc636408946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r642045492
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions =
> +      [
> +        {
> +          assertion = with cfgIni."sr.ht"; private-key != null && stringLength private-key == 44;

removed the extra "private-key" assertion
