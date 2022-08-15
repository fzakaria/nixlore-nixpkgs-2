From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Mon, 15 Aug 2022 05:57:42 +0000
Message-ID: <161805.c1214646192@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1214646192
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, the other options are available now as well. If you're running Keycloak, I had success with this configuration:

```nix
{
  services.outline = {
    oidcAuthentication = {
      clientId = "outline";
      clientSecretFile = "/var/lib/outline/oidc_secret";
      authUrl = "https://accounts.example.com/auth/realms/default/protocol/openid-connect/auth";
      tokenUrl = "https://accounts.example.com/auth/realms/default/protocol/openid-connect/token";
      userinfoUrl = "https://accounts.example.com/auth/realms/default/protocol/openid-connect/userinfo";
      displayName = "Keycloak";
    };
  };
}
```
