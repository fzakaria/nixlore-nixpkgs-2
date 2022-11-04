From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Fri, 04 Nov 2022 14:02:07 +0000
Message-ID: <191768.c1303601885@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1303601885
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess `settings.analytics.check_for_updates` should be set to `false` by default since updates are NixOS' responsability. But I may be wrong, I don't know grafana well enough.

As far as I can tell, the option should be pretty harmless since it only polls if there's an update, never tries to update anything, as stated in the docs: https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#check_for_updates .
I guess we might as well turn it off (why poll Github when we can, like, not do that?), but I'm not sure. For the time being, I'd like to play it safe and leave as much settings as possible to match defaults.
