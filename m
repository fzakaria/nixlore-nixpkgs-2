From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sat, 12 Feb 2022 18:40:31 +0000
Message-ID: <143134.c1037382349@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1037382349
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice fix for the ldap option!

> just realised that the PAM daemon also uses the `/etc/kanidm/config` file. Now I get your point.

Yeah, that was my reason to leave everything under `services.kanidm`. I find it easier to discover if everything is under one scope (e.g. through https://search.nixos.org/options) and if one doesn’t need to touch `programs.kanidm` to configure the pam service in `services.kanidm`.

From what I can see, the `security.pam` options _only_ change the pam configuration and do not enable any services. Instead, the dovecot service has an `enablePAM` option that also sets `security.pam.services.dovecot2` (cups and doas seem to do something similar). I guess it makes sense to follow the same scheme for kanidm.
I have a working `config.security.pam` option locally, however, I needed some changes in the pam config that probably shouldn’t be upstreamed, so I need to write a test and trim down the diff before it’s ready. It may take a while until I find the time and motivation to do that, so I don’t want to stall this PR for it :)
