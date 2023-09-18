From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: ensure PATH is not clobbered for dropin service units
Date: Mon, 18 Sep 2023 22:14:08 +0000
Message-ID: <254378.c1724532095@nixpkgs.nixlore.dev>
In-Reply-To: <254378@nixpkgs.nixlore.dev>
References: <254378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254378#issuecomment-1724532095
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems odd to me. We do generally "clobber" `PATH` when we enable units from `systemd.packages`. We usually have to enable them with `systemd.services.foo.wantedBy = ["multi-user.target"];`, which implicitly creates an otherwise empty `systemd.services.foo` definition, which then gets a default `path`, which results in `Environment="PATH=...."` in `/etc/systemd/system/foo.service.d/overrides.conf`.

I don't see why dropin units are unique here? It's the same exact situation.
