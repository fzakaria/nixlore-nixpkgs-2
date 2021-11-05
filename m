From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 05 Nov 2021 14:33:37 +0000
Message-ID: <141650.rc743713792@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc742957559@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc742957559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r743713792
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,122 @@
> [...]
> +          User = "agate";
> +          Group = "agate";
> +          NoNewPrivileges = true;
> +          LimitNOFILE = 65536;
> +        };
> +      };
> +
> +    environment.systemPackages = [ cfg.package ];

you are correct though, if it's a single action that can be easily done with other tools there's not much benefit. we don't know how complicated it is to generate certificates for agate, so really it all depends on how involved that process is. maybe other people have other views on this, but we'd only add it if three lines of `certtool` or a bit of `easy-rsa` can't do it. hope that helps.
