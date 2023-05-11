From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-mitm: move to top level
Date: Thu, 11 May 2023 06:42:08 +0000
Message-ID: <230834.rc1190702569@nixpkgs.nixlore.dev>
In-Reply-To: <230834@nixpkgs.nixlore.dev>
References: <230834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230834#discussion_r1190702569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-audit/default.nix b/pkgs/tools/security/ssh-audit/default.nix
> @@ -1,23 +1,53 @@
> [...]
> +          inherit version;
> +          hash = "02kbzd6sjfkqan3miwj1wqyddfxc2b6hi7p5s4dvqjb3gif2bdfj";
> +        };
> +      });
> +    };
> +  };
> +in
> +with py.pkgs;

Not a fan of bringing the whole package set into the scope for the whole derivation.
