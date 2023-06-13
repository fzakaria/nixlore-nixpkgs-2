From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Tue, 13 Jun 2023 15:07:53 +0000
Message-ID: <222536.c1589503780@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1589503780
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've put quite some effort into the documentation strings, and since the hostapd documentation is basically nonexistent I'd like to keep them so users will have an easier time configuring this. But this shouldn't conflict with moving them into the freeform settings and removing the manual assignments.

Yeah, it's probably good to keep it, it's well written and the upstream documentation is meh (no manpage and the only real description of the options I've found is the example config file in the source code).

> > Freeform attributes cannot depend on other attributes of the same set without infinite recursion:
> > To prevent this, declare options for all attributes that need to depend on others. For above example this means to declare logLevel to be an option.
> 
> So apparently we won't be able to skip defining the options we want to set anyway.

Is that an issue? Which ones would you want to set depending on another value in settings? The only thing that setting a value there should do (inside the same module) should be to include it in the configuration file, imo, and not cause other options to change.

I'd keep those where you actually want to do that, like you have right now, outside of settings, and do something like

    settings.isolate_ap = mkDefault cfg.isolateAp;

for each (using mkDefault, mkIf, etc. where applicable).
