From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Thu, 19 Jan 2023 17:18:59 +0000
Message-ID: <161805.c1397334572@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1397334572
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yeah, sorry about that)

So, first of all, configure your Dex. Then you will be able to download your oidc configuration — it will be available at https://dex.hostname/.well-known/openid-configuration

Then use something akin to this:
```
    oidcAuthentication =
        let
          oidcUrl = "https://dex.hostname";
          oidcConf = with builtins; fromJSON (readFile ./openid-configuration-dex.json);
        in
        {
          clientId = "outline";
          clientSecretFile = "/var/lib/outline/outline-oidc-secret";
          scopes = [ "openid" "email" "profile" ];
          usernameClaim = "preferred_username";
          displayName = "Dex";

          authUrl = oidcConf.authorization_endpoint;
          tokenUrl = oidcConf.token_endpoint;
          userinfoUrl = oidcConf.userinfo_endpoint;
        };
```
