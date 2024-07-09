From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Tue, 09 Jul 2024 12:44:19 +0000
Message-ID: <188086.c2217611175@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-2217611175
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said here: https://github.com/ungoogled-software/ungoogled-chromium/issues/2932#issuecomment-2217556022
I think we definitely want to allow system-wide extensions for chromium.

They usually are in `/usr/share/chromium/extensions` - a path that we may not use in NixOS, so we're effectively missing a chromium feature, compared to other distros.

When looking at GUIX' approach, before aquiring the (proposed in this PR) extension search path, it seems like they were just substituting `/usr/share/chromium/extensions` with `/run/current-system/profile/share/chromium/extensions`: https://issues.guix.gnu.org/44335#1-lineno55

Do we know the reason, they migrated away from that (arguably simpler) approach, in favor of the search path patch?
Do we know if their reasoning applies to us?

Do you think taking that simpler approach clould be a reasonable compromise @networkException?
