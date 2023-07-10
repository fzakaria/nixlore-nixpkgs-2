From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make swraid optional
Date: Mon, 10 Jul 2023 15:44:28 +0000
Message-ID: <183314.c1629223564@nixpkgs.nixlore.dev>
In-Reply-To: <183314@nixpkgs.nixlore.dev>
References: <183314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314#issuecomment-1629223564
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased and switched the release notes and stateVersion condition to 23.11.

I think that the options should be moved out of `boot.initrd.services.swraid` and to something like `boot.swraid`, since this config is relevant to stage-2 as well. I'd start with enabling it in stage-1 iff it's enabled for stage-2, and not worry about distinguishing between stage-2-only and both-stages support for now.

I don't think we need to provide backwards-compatibility aliases since stage-1 systemd is still marked as experimental.

Thoughts?
