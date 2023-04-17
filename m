From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.fail2ban.bantime-increment: formula vs multipliers
Date: Mon, 17 Apr 2023 12:08:21 +0000
Message-ID: <226631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226631
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In `services.fail2ban` NixOS module, both options `bantime-increment.formula` and `bantime-increment.multipliers` have a default value.

However, it does not make sense that both options are configured in the same time. According to the [documentation](https://github.com/fail2ban/fail2ban/blob/2b98f461bb93c6a1a1cec1481fa94b7a84342977/config/jail.conf#L70), it seems `bantime-increment.multipliers` would have priority over `bantime-increment.formula` if both are configured (emphasis is mine):

> "bantime.multipliers" used to calculate next value of ban time **instead of formula**

What am I supposed to do in order to use `bantime-increment.formula`? Set `bantime-increment.multipliers` to an empty string?

### Notify maintainers

@Izorkin You committed https://github.com/NixOS/nixpkgs/commit/f1d7dfe29f091639d935358f2d3a4ee94973d30a, do you know how to use `bantime-increment.formula`?

@pennae @ncfavier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226631
