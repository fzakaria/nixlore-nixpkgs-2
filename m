From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 14 Feb 2023 20:31:03 +0000
Message-ID: <216230.rc1106339154@nixpkgs.nixlore.dev>
In-Reply-To: <216230.rc1105537575@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.rc1105537575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1106339154
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,143 @@
> [...]
> +      wantedBy = ["multi-user.target"];
> +      after = [ "network.target" ];
> +      restartIfChanged = true;
> +      startLimitIntervalSec = 60;
> +      startLimitBurst = 3;
> +      serviceConfig = {
> +        User = "root";
> +        Group = "root";

In fact I'll remove all the user part like you said because this service would indeed require root user. 
The point of it is to put some of your vault data in specific location and interacts with systemd services so yes root is required.
