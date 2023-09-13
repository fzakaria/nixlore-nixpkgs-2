From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: support specifying multiple jobs
Date: Wed, 13 Sep 2023 21:31:41 +0000
Message-ID: <254370.rc1325099233@nixpkgs.nixlore.dev>
In-Reply-To: <254370.rc1325035397@nixpkgs.nixlore.dev>
References: <254370@nixpkgs.nixlore.dev> <254370.rc1325035397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254370#discussion_r1325099233
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -2,63 +2,103 @@
> [...]
> -          type = with types; listOf str;
> +        jobs = mkOption {
>            default = [];
> -          example = ["-G1"];
> -          description = lib.mdDoc "Additional flags to pass to MTR.";
> +          #defaultText = literalExpression "pkgs.mtr-exporter";
> +          description = mdDoc "List of MTR jobs. Will be added to /etc/mtr-exporter.conf";
> +          type = types.listOf (types.submodule {

Had no idea this existed. Thanks.
