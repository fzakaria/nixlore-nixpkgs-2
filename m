From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: add config option for multiple configurations
Date: Wed, 18 Aug 2021 11:54:19 +0000
Message-ID: <134384.c901050580@nixpkgs.nixlore.dev>
In-Reply-To: <134384@nixpkgs.nixlore.dev>
References: <134384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134384#issuecomment-901050580
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The naming of virtualHosts, proxyPass, and locations is intended to make things consistent with the other reverse proxies, correct ? I'm just wondering for somebody knowing caddy how much of a learning curve it will represent ? (I feel a bit that it inherits some of the cruft of other reverse proxies. But again consistency might be better to help other people try it)

Spot on. A bit of a double-edged sword. I don't know enough about `caddy`, `caddy` users, or potential `caddy` users to tell if this would be a good thing or not. As mentioned, I modeled the `httpd` service around `nginx` - not because the `nginx` options fit `httpd` well, but because it gave a relatively consistent interface that had a good paradigm. `caddy` users like yourself and @davidak would be able to make a judgement call on whether this sort of abstraction is good or bad.

> One question that I have regarding this, is that there are some global snippets that need to be defined. Is there the same concept for httpd and nginx ? In my case those snippets are in the caddy.configFile. Perhaps those should just be part of the general caddy.configFile definition ?

Depending on what specifically you mean we might be able to infer the need for something based on options and automatically add it, or have an `extraConfig`.

> One other question is that inside a matcher there is an order for the rules to be matched. Here the extraConfig would need to put first, however in other cases it might need to appear last. I'm not sure about that should work in practice.

There is a fun, and highly underused, pattern in NixOS modules to use the `extraConfig` option to generate a configuration file. If you follow this pattern you could say something like `extraConfig = lib.mkBefore "# stuff to go at/near the top of the config file";` and/or `extraConfig = lib.mkAfter "# stuff to go at/near the bottom of the config file";`. See the [services.openssh](https://github.com/NixOS/nixpkgs/blob/release-21.05/nixos/modules/services/networking/ssh/sshd.nix#L496) module for an example of how this can work.

---

I'm not invested in `caddy` so don't have any major opinions. I do like the idea of having **all** the web servers roughly conform to a similar options api, but I don't have the time/ability to do it all myself... and if I'm not a user, these are probably decisions I shouldn't be making... :wink: So I'll let those who have a more vested interest in I run with it. As mentioned, if needed, I'm here to help.
