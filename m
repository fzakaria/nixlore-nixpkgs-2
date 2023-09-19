From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: support specifying multiple jobs
Date: Tue, 19 Sep 2023 22:56:56 +0000
Message-ID: <254370.rc1330784021@nixpkgs.nixlore.dev>
In-Reply-To: <254370.patch.4e587ac82107@nixpkgs.nixlore.dev>
References: <254370@nixpkgs.nixlore.dev> <254370.patch.4e587ac82107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254370#discussion_r1330784021
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -2,63 +2,119 @@
> [...]
> +        package = mkOption {
> +          type = types.package;
> +          default = pkgs.mtr-exporter;
> +          defaultText = literalExpression "pkgs.mtr-exporter";
> +          description = mdDoc "The MTR exporter package to use.";
>          };
>  
> -        mtrFlags = mkOption {

shouldn't we add `mkRemovedOptionModule` for this one too?
