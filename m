From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add realmImportsDirectory config
Date: Mon, 19 Dec 2022 18:00:27 +0000
Message-ID: <206729.c1358033941@nixpkgs.nixlore.dev>
In-Reply-To: <206729@nixpkgs.nixlore.dev>
References: <206729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206729#issuecomment-1358033941
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I would love to support declarative realms as well, but in my mind, that would entail having a settings-like interface where you can write the realm spec in nix. 

If I reworked this PR in this way how would you feel? Last time I added a bunch of nixos options there was some pushback due to the complexity.  I would be happy to add this similar to how it was done for grafana https://github.com/nixos/nixpkgs/blob/nixpkgs-unstable/nixos/modules/services/monitoring/grafana.nix.


The specification is reasonably easy to find with an export. Here is an example with some of the options.

```nix
let keycloak-realms = pkgs.runCommand "keycloak-realms" {} ''
      mkdir -p $out
      echo '${builtins.toJSON example-realm}' > $out/example-realm.json
   '';

    # https://github.com/keycloak/keycloak-demo/blob/master/demo-realm.json
    example-realm = {
      realm = "demo1";
      enabled = true;

      users = [{
        username = "costrouc";
        enabled = true;
        firstName = "Chris";
        lastName = "Ostrouchov";
        credentials = [{
          type = "password";
          value = "test";
        }];
        realmRoles = [
          "user"
        ];
      }];

      groups = [{
        name = "admin-group";
        path = "/admin-group";
        attributes = {
          key = ["value1" "value2"];
        };
        realmRoles = [];
      }];

      roles = {
        realm = [
          {
            name = "user";
            description = "User privileges";
            attributes = {};
          }
          {
            name = "admin";
            description = "Administrator privileges";
            attributes = {};
          }
        ];
      };

      defaultRoles = [
        "user"
      ];

      clients = [
        {
          clientId = "conda-store";
          enabled = true;
          publicClient = false;
          serviceAccountsEnabled = true;
          redirectUris = [
            "https://example.com/callback"
          ];
          webOrigins = [
            "https://example.com"
          ];
        }
        {
          clientId = "demo-new-one";
          enabled = true;
          publicClient = false;
          clientAuthenticatorType = "client-secret";
          secret = "mysupersecret";
          redirectUris = [
            "https://demo-new-one.com/callback"
          ];
        }
      ];
    };
in {
services.keycloak.realmImportsDirectory = "${keycloak-realm}";
```}
