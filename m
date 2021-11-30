From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nncp: 7.7.0 -> 8.0.2, add NixOS module
Date: Tue, 30 Nov 2021 12:46:05 +0000
Message-ID: <146011.rc759242856@nixpkgs.nixlore.dev>
In-Reply-To: <146011.patch.8d45e389e1da@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev> <146011.patch.8d45e389e1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011#discussion_r759242856
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
> @@ -0,0 +1,151 @@
> [...]
> +          type = types.str;
> +          description = ''
> +            UNIX user to run the daemon as.
> +            What permissions the daemon requires depends on
> +            whether <literal>autotoss</literal> is enabled and which
> +            commands are enabled for remote execution.
> +          '';
> +          default = "nobody";

As already mentioned [nobody/nogroup shouldn't be used](https://github.com/NixOS/nixpkgs/issues/55370).
