From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 14:50:04 +0000
Message-ID: <192285.rc1049734690@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049734690
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1029 @@
> [...]
> +          [ "tcp:${toString cfg.dist.epmdPort}" "tcp:${toString cfg.dist.portMin}-${toString cfg.dist.portMax}" ]
> +          (mkIf (web.http.port != 0) [ "tcp:${toString web.http.port}" ])
> +        ]);
> +        SocketBindDeny = mkIf (!hasSmtp) "any";
> +      };
> +    };
> +
> +    environment.systemPackages = mkIf (cfg.installWrapper) [ userWrapper ];

I'm also currently struggling with the same problem (I wish to expose a package from a module). A different approach I came up with (though hasn't implemented yet) is adding a package via the overlays mechanism. Then the package can be referenced from anywhere (via `pkgs.${theNameWePutItUnder}`) and the user has the choice of putting it is `systemPackages`, using it in their home-manager configuration, or many other ways of making use of it that I can't think of right now.

Please consider that as an alternative, but I am not entirely happy with it and am still looking for a less magical-looking approach.
