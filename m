From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 29 May 2021 21:28:14 +0000
Message-ID: <113244.rc641985991@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc636408946@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc636408946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r641985991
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

In sourcehut it comes from: https://git.sr.ht/~sircmpwn/meta.sr.ht/tree/master/item/config.example.ini#L84

The example config is out of date (and i don't think it's up live anymore, i guess i have to go update it).
