From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sat, 12 Feb 2022 17:33:06 +0000
Message-ID: <143134.c1037335283@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1037335283
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually instead of `programs.kanidm` it should likely be `security.kanidm`, wouldn't you agree?

~~I don't think so, as `kanidm` strikes me purely as a client program. It doesn't interact with the operating system at all, only with the remote service. I always interpreted `security.*` as modules with deep OS integration, e.g. polkit or acme.~~

~~One similar case would be openssh: `programs.ssh` is for client config, `services.openssh` for the server.~~

**Edit:** Ouh, just realised that the PAM daemon also uses the `/etc/kanidm/config` file. Now I get your point.

I just discovered that there is this namespace called `security.pam.services.*`. Maybe enabling the unixd should happen there? General Kanidm client/PAM config could then happen under `security.kanidm` like you proposed. The kanidm service would then be the only thing configured in `services.kanidm`.

Unfortunately I don't have a good understanding of what PAM does, so I'm somewhat unsure what would be a good structure here.
