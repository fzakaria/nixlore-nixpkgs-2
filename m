From: "vsharathchandra" <vsharathchandra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Sat, 23 Mar 2024 08:08:46 +0000
Message-ID: <219942.rc1536592842@nixpkgs.nixlore.dev>
In-Reply-To: <219942.rc1535840018@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.rc1535840018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1536592842
X-GitHub-Login: vsharathchandra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +        {
> +          systemd = {
> +            services."druid-${name}" = {
> +              after = [ "network.target" ];
> +              description = "Druid ${name}";
> +              environment = {
> +                DRUID_JAVA_HOME = "${serviceOptions.jdk}";
> +              };

Removed this and added the jdk to path
