From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 20 Jul 2022 15:40:12 +0000
Message-ID: <162484.rc925763712@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc892845655@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc892845655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r925763712
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      # If things are expected to change often, put it in the bundle!
> +      bundle = pkgs.callPackage ./bundle.nix
> +        (cfg.bundle // { inherit executable; });
> +
> +      # This indirection is required to ensure the nix path
> +      # gets copied over to the target machine in remote deployments.
> +      # Furthermore, it's important that we use exec to
> +      # run the binary otherwise we get process leakage.

this get's executed every deploy so you end up with many more, we had some issues with this, which was worked around by just killing all the old webapps everytime cpu peaked above 80%.
Untill I finally found out this was the cause.
