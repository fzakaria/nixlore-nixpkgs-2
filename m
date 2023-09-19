From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: support specifying multiple jobs
Date: Tue, 19 Sep 2023 22:57:16 +0000
Message-ID: <254370.rc1330784197@nixpkgs.nixlore.dev>
In-Reply-To: <254370.patch.4e587ac82107@nixpkgs.nixlore.dev>
References: <254370@nixpkgs.nixlore.dev> <254370.patch.4e587ac82107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254370#discussion_r1330784197
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -2,63 +2,119 @@
> [...]
> +          type = types.package;
> +          default = pkgs.mtr;
> +          defaultText = literalExpression "pkgs.mtr";
> +          description = mdDoc "The MTR package to use.";
> +        };
> +
> +        jobs = mkOption {
>            default = [];

If we exclude this we can also drop the `assertion`.
