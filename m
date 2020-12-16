From: "massimo-zaniboni" <massimo-zaniboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ``services.redmine.settings.production.email_delivery.smtp_settings`` has no effect
Date: Wed, 16 Dec 2020 01:30:35 +0000
Message-ID: <106992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106992
X-GitHub-Login: massimo-zaniboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

``services.redmine.settings.production.email_delivery.smtp_settings`` and ``services.redmine.settings.production.email_delivery.sendmail_settings`` have no effect. 

**Expected behavior**

I had to configure equivalent options inside ``services.redmine.extraEnv``, despite the best place is ``services.redmine.settings``.

**To Reproduce**

In this configuration example I comment with ``GOOD`` and ``BAD`` 

```
services.redmine = {
  enable = true;
  # package = redmineCustom;
  database.name = "redmine";
  database.type = "postgresql";
  database.user = "redmine";
  database.port = 9054;

  port = 3000;

  settings = {
    production = {
      email_delivery = {

        # GOOD: this is read and activated
        delivery_method =  "smtp";

        # BAD: these settings does not make effect,
        # despite they are reported inside
        # > /var/lib/redmine/config/configuration.yml
        #
        smtp_settings = {
          enable_starttls_auto = true;
          address = "mail.example.com";
          port = 587;
          domain = "example.com";
          authentication = "plain";
          user_name = "test@example.com";
          password = "${pswd}";
        };
      };
    };
  };

  # GOOD: these settings are read and activated,
  # but this is a work around 
  extraEnv = ''
config.action_mailer.perform_deliveries = true
config.action_mailer.raise_delivery_errors = true

config.action_mailer.delivery_method = :smtp
config.action_mailer.smtp_settings = {
  address:              'mail.example.com',
  port:                 587,
  domain:               'example.com',
  user_name:            'test@example.com',
  password:             '${pswd}',
  authentication:       'plain',
  enable_starttls_auto: true,
  openssl_verify_mode: 'none'
};
  '';
};
```
**Notify maintainers**

@aanderse

**Metadata**

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
These paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev
copying path '/nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.2238.b94726217f7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2238.b94726217f7, nixos-unstable-21.03pre244045.1179840f9a8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: [services.redmine]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106992
