From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Add rfc42 settings option
Date: Wed, 26 Jul 2023 10:18:28 +0000
Message-ID: <244626.c1651479095@nixpkgs.nixlore.dev>
In-Reply-To: <244626@nixpkgs.nixlore.dev>
References: <244626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244626#issuecomment-1651479095
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you be ok with the change if the docstring were more explicit that usually using the other options (which assemble a Caddyfile) is preferred?

I think we should provide a rfc42 style settings option for the json config, because it means that we can utilize the module system to merge json configs. If you need features from the json config, you currently have to do something like
```nix
configFile = pkgs.writeText "caddy.json" (builtins.toJSON {
  …
});
```
which then can't be merged or overridden anymore.
