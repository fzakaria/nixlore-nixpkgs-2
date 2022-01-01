From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sat, 01 Jan 2022 14:53:25 +0000
Message-ID: <153072.rc777114641@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r777114641
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,247 @@
> [...]
> +  config = mkIf cfg.enable {
> +    users.users = {
> +      "nx" = {
> +        group = "nx";
> +        isSystemUser = true;
> +        shell = "${nxserver}/NX/etc/nxserver";
> +        home = "/var/lib/nxserver/nx";
> +        createHome = true;

Please use `StateDirectory` to create this directory instead.
