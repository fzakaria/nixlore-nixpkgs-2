From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/keycloak: Add systemd startup notification
Date: Wed, 02 Oct 2024 14:41:15 +0000
Message-ID: <250638.c2388829835@nixpkgs.nixlore.dev>
In-Reply-To: <250638@nixpkgs.nixlore.dev>
References: <250638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250638#issuecomment-2388829835
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is only applicable if keycloak runs on the same machine as oauth2-proxy.

True!  Which is why I made this feature conditional on both keycloak and oauth2-proxy being enabled on the same machine:

```
      let needsKeycloak = lib.elem cfg.provider ["keycloak" "keycloak-oidc"]
                          && config.services.keycloak.enable;
```

Have you run into problems caused by this?
