From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 16:45:30 +0000
Message-ID: <157329.rc800851359@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800851359
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
> @@ -0,0 +1,68 @@
> [...]
> +`switch-to-configuration` to restart/reload units. The script will take these
> +wishes into account and will incorperate the unit configuration as described
> +above. This means that the activation script will "fake" a modified unit file
> +and `switch-to-configuration` will act accordingly. By doing so, configuration
> +like [systemd.services.\<name\>.restartIfChanged](#opt-systemd.services) is
> +respected. Since the activation script is run **after** services are already
> +stopped, [systemd.services.\<name\>.stopIfChanged](#opt-systemd.services)
> +cannot be taken into account anymore and the unit is always restarted.

So this means that if `systemd.services.nginx.stopIfChanged` is set to `true` for example, it will be restarted and then stopped afterwards?

Or does it stay in the stopped state even if it changed?
Or should it rather be the following?
```suggestion
respected. Since the activation script is run **after** services are already
stopped, [systemd.services.\<name\>.stopIfChanged](#opt-systemd.services)
cannot be taken into account anymore and the unit is always stopped.
```
Okay, so after reading the whole thing I think I got it:
The service is sopped and then started instead of being restarted in one go if this option is set?
Maybe this should be clarified then to improve understandability.
