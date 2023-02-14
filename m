From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 14 Feb 2023 09:39:48 +0000
Message-ID: <216230.rc1105537575@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1105537575
X-GitHub-Login: pennae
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

does this have to run as root, or could it use DynamicUser? (DynamicUser is usually preferrable where it's possible. not knowing anything about this service it does seem like running them all as the same uid/gid is good for isolation?)
