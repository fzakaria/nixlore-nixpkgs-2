From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: add secretFile option for declarative configs (again)
Date: Wed, 02 Mar 2022 13:17:03 +0000
Message-ID: <162479.c1056920816@nixpkgs.nixlore.dev>
In-Reply-To: <162479@nixpkgs.nixlore.dev>
References: <162479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162479#issuecomment-1056920816
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this in a VM and can confirm the values from `secretFile` are applied correctly.
The configuration used for the test was:
```nix
          system.activationScripts.create-mm-secrets = ''
            cat > /var/lib/mattermost/secrets.json << END

            {
              "PasswordSettings": {
                "MinimumLength": 7
              }
            }

            END
          '';

          # Test-Specific configuration for the module
          services.mattermost = {
            enable = true;
            mutableConfig = false;
            siteUrl = "http://localhost";

            secretFile = "/var/lib/mattermost/secrets.json";

            extraConfig = {
              PasswordSettings = {
                MinimumLength = 5;
                Lowercase = false;
                Number = false;
                Uppercase = false;
                Symbol = false;
              };
            };
          };

```
Which results in `MinimumLength` to be set to 7 correctly (overriding the 5 from extraConfig).

Since all mattermost configuration options can be overridden by environment variables, wouldn't it make more sense to add a `environmentFile` like other services do? I think it would make the module simpler and get rid of merging values
