From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: start freshclan after network-online target
Date: Tue, 18 Jan 2022 13:12:52 +0000
Message-ID: <155207.c1015399412@nixpkgs.nixlore.dev>
In-Reply-To: <155207@nixpkgs.nixlore.dev>
References: <155207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155207#issuecomment-1015399412
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably this is a NixOS specific problem because we don't do what upstream intended, right? Why don't we just follow what upstream recommends.

We might even consider using the upstream unit (via `systemd.packages = [ pkgs.clamav ];` and then customizing additionally (with `systemd.services.clamav-freshclam.serviceConfig.PrivateTmp = true`, etc...).

_(I'll refrain from mentioning submitting PRs upstream because out of scope of this discussion :smile:)_
