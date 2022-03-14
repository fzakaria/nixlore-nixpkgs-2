From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pounce: init module
Date: Mon, 14 Mar 2022 16:34:11 +0000
Message-ID: <163862.rc826154799@nixpkgs.nixlore.dev>
In-Reply-To: <163862.rc825324328@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev> <163862.rc825324328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862#discussion_r826154799
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
> @@ -0,0 +1,224 @@
> [...]
> +    };
> +
> +    users.users = optionalAttrs (cfg.user == defaultUser) {
> +      ${defaultUser} =
> +        { description = "Pounce server daemon owner";
> +          group = cfg.group;
> +          home = cfg.dataDir;
> +          isNormalUser = true;

I've started polishing the module. I am not too sure about how I should use ```settings``` as pointed out by @aanderse
