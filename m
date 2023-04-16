From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Sun, 16 Apr 2023 16:18:03 +0000
Message-ID: <216230.rc1167971075@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1167971075
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,145 @@
> [...]
> +      description = "Vault-agent ${name} daemon";
> +      wantedBy = ["multi-user.target"];
> +      after = [ "network.target" ];
> +      startLimitIntervalSec = 60;
> +      startLimitBurst = 3;
> +      serviceConfig = {
> +        User = "root";
> +        Group = "root";

```suggestion
```

I believe this can be omitted, as `root` is the default
