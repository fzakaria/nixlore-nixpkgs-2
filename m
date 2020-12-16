From: "massimo-zaniboni" <massimo-zaniboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ``services.redmine.settings.production.email_delivery.smtp_settings`` has no effect
Date: Wed, 16 Dec 2020 22:52:18 +0000
Message-ID: <106992.c747089058@nixpkgs.nixlore.dev>
In-Reply-To: <106992@nixpkgs.nixlore.dev>
References: <106992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106992#issuecomment-747089058
X-GitHub-Login: massimo-zaniboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any ideas on that? Maybe a toYAML function that has a boolean quote option to generate YAML without quotes? thinking

Probably it is better improving `toYAML` and if a key like `sendmail_settings` does not contain any special character, then it is rendered without the surrounding `"..."`. I'm not an expert of Nix, but I can inspect the usage of `toYAML` and if it seems that it does not break anything, maybe make a PR.

In the mean-time I can improve the documentation of Redmine service, because the current work-around is fully functional.

> I'm guessing there is a significant difference between "sendmail" and :sendmail...

mmh... I'm not an expert of RoR, but it seems that `"sendmail"` is equivalent to `:sendmail` and it is working correctly. The same for `:plain` and similar flags.
