From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ``services.redmine.settings.production.email_delivery.smtp_settings`` has no effect
Date: Wed, 16 Dec 2020 22:22:41 +0000
Message-ID: <106992.c747076221@nixpkgs.nixlore.dev>
In-Reply-To: <106992@nixpkgs.nixlore.dev>
References: <106992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106992#issuecomment-747076221
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@massimo-zaniboni I have tested this and the issue appears to be that `pkgs.format.yaml {}.generate` writes `YAML` files with everything quoted.

ping @Infinisil

In https://github.com/NixOS/nixpkgs/commit/dee97b8b44d549fba19b14d351b1492cb6714152#diff-f27d972cacce9ad1efc939816e54a99ac406ff571053fe23ba50a3a233836ef2 I switched `redmine` from using an `extraConfig` to a `settings` option, utilizing `pkgs.formats.yaml`. From my preliminary investigation it seems like quoted `YAML` doesn't work well with `redmine` (presumably the `ruby` `actionmailer` package). I'm guessing there is a significant difference between `"sendmail"` and `:sendmail`...

`YAML` that works with redmine:
```
default:
  email_delivery:
    delivery_method: :sendmail
    sendmail_settings:
      arguments: "-i"
      location: "/run/wrappers/bin/sendmail"
```

`YAML` that **doesn't** work with `redmine`:
```
{
  "default": {
    "email_delivery": {
      "delivery_method": "sendmail",
      "sendmail_settings": {
        "arguments": "-i",
        "location": "/run/wrappers/bin/sendmail",
      }
    }
  },
```

Any ideas on that? Maybe a `toYAML` function that has a boolean `quote` option to generate `YAML` without quotes? :thinking:
