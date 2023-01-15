From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Sun, 15 Jan 2023 17:15:07 +0000
Message-ID: <201562.c1383204220@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1383204220
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've just spent a little while looking into make use of systemd sandboxing and have a question of module design practice.
> 
> The defaults specified for each option are currently set to match the defaults set by the application itself if no alternative is specified.
> 
> For NixOS modules, is it generally preferred that we ignore application defaults and provide our own? If it is not generally preferred, is it occasionally preferred for reasons such as security?

In NixOS modules, we have the "Linux distribution" reasoning, so we have two objectives: integration for usability/reliability/etc. and security.

- Providing built-in hardening is nice but can break a bit of usability, I argue that it's fine because we can iterate over this and fix it.
- Deviating from the upstream standards should be done only for the sake of accommodating NixOS (because we are bizarre), respecting "upstream-upstream" standards (i.e. systemd mandates to do things like this, and it will make it better for reliability/usability/stability/etc.), for example, the comment on PIDFile or a "seemingly valid" reason (not doing this causes unwanted X effect).

> Assuming a yes to either of the previous questions, and given the requirement for relative paths for StateDirectory and similar directives, should the module attempt to do anything smart when the user sets these flags to values that are not compatible?

It would make your module quite complicated and a lot of existing modules do not behave under such drastic constraints, so I would say no.

The good thing to do for us would be to address this at a more fundamental level so that everyone can provide different values and things should work "as-is", this may come as a treewide change later in the future.

So no worries, it's already a lot of work to get it right in the defaults and reasonable values!
