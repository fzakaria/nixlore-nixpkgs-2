From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix.agent2: init at 5.0.5
Date: Sun, 28 Mar 2021 20:28:33 +0000
Message-ID: <117538.rc602928235@nixpkgs.nixlore.dev>
In-Reply-To: <117538.rc602923746@nixpkgs.nixlore.dev>
References: <117538@nixpkgs.nixlore.dev> <117538.rc602923746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117538#discussion_r602928235
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +    installPhase = ''
> +      install -Dm0644 src/go/conf/zabbix_agent2.conf $out/etc/zabbix_agent2.conf
> +      install -Dm0755 src/go/bin/zabbix_agent2 $out/bin/zabbix_agent2
> +    '';
> +
> +    # run `go mod vendor` from the correct directory
> +    overrideModAttrs = (_oldAttrs : {

That's great! Thanks for taking a look. Would you be willing to make a PR? I can test.
