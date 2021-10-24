From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Sun, 24 Oct 2021 15:22:11 +0000
Message-ID: <141240.c950343821@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#issuecomment-950343821
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think OLC doesn't fit well with the general NIxOS philosophy, of having declarative configuration entirely controlled by NixOS modules, because the actual system configuration might diverge over time from what is configured through the modules. However, it is a powerful feature, and might be necessary for some people, and we don't want to block them from using NixOS.

IMO, the best solution would be to have this depend on the `enableStatefulConfiguration` option (of whatever it should be called). If `false` (the default), state is read-only (i.e. in `/etc`), managed entirely by NixOS. If `true`, state is writable by OpenLDAP, and only initialized from the Nix configuration, and therefore must live in `/var`. I realize this is a bit more work to implement, but this seems like it would be the best long term. What do you think?
