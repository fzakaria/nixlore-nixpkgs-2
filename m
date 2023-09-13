From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: support specifying multiple jobs
Date: Wed, 13 Sep 2023 20:15:35 +0000
Message-ID: <254370.rc1325033297@nixpkgs.nixlore.dev>
In-Reply-To: <254370.patch.4e587ac82107@nixpkgs.nixlore.dev>
References: <254370@nixpkgs.nixlore.dev> <254370.patch.4e587ac82107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254370#discussion_r1325033297
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -2,63 +2,103 @@
> [...]
>    options = {
>      services = {
>        mtr-exporter = {
> -        enable = mkEnableOption (lib.mdDoc "a Prometheus exporter for MTR");
> +        enable = mkEnableOption (mdDoc "a Prometheus exporter for MTR");
>  
> -        target = mkOption {
> +        address = mkOption {

We can use `mkRemovedModuleOption` to make this more explicit and clear for users.
