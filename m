From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Tue, 13 Jun 2023 11:36:30 +0000
Message-ID: <222536.c1589125475@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1589125475
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And if you want to reduce maintenance cost, I suggest removing some of those options that are only used to add a single value to the file, like apIsolate, and have users write settings.ap_isolate = true instead. Of course, the trade-off is documentation.

I've put quite some effort into the documentation strings, and since the hostapd documentation is basically nonexistent I'd like to keep them so users will have an easier time configuring this. But this shouldn't conflict with moving them into the freeform settings and removing the manual assignments.

> Is there an actual _concrete case_ where this currently won't work? I would argue any potential option that may be added in the future which doesn't conform to the generated format isn't enough to justify not fully using settings for everything right now and adapting it when it happens, because it seems very unlikely. The module has to be changed either way when hostapd updates and someone wants to use that option.

The BSS state of course, but we have to handle that one specially either way. I'm not seeing any others right now, I'm probably just too paranoid. So maybe two `settings` definitions is the way to go afterall, one for interface-global settings and one for bss-specific settings. Lets try :)

**EDIT:**

Just saw [this in the manual](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules)

>  Freeform attributes cannot depend on other attributes of the same set without infinite recursion:
> To prevent this, declare options for all attributes that need to depend on others. For above example this means to declare logLevel to be an option.

So apparently we won't be able to skip defining the options we want to set anyway.
