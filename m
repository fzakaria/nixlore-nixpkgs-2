From: "rrrnld" <rrrnld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libgweather: 3.36.1 -> 3.36.2
Date: Thu, 03 Jun 2021 11:37:30 +0000
Message-ID: <125398.c853803115@nixpkgs.nixlore.dev>
In-Reply-To: <125398@nixpkgs.nixlore.dev>
References: <125398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125398#issuecomment-853803115
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I understand it, this version breaks met.no terms of service, see https://gitlab.gnome.org/GNOME/libgweather/-/compare/3.36.1-fixed...3.36.2

I don't think so. The linked issue contains [a statement of one of the maintainers of the met.no API](https://gitlab.gnome.org/GNOME/libgweather/-/issues/82#note_1056221), which reads (emphasis by me):

> The aa037rv1tsaszxi6o.api.met.no subdomain belongs to GNOME and can be used for all libgweather versions. The question arises when a third party makes an app using the library and generates a lot of traffic. If they don't supply contact information in the UA header there's little point in us contacting the GNOME developers, so in the worst case we will have to block libgweather entirely. **That's why it is important that non-GMOME apps have correct UA identification and don't use the GNOME subdomain** (which I was told would probably not be an issue).

If I understand this correctly, this means: Use a unique user agent, unless you're a Gnome app. It's not a problem of the library per se.

The diff you linked to also contains [a statement in the changelog](https://gitlab.gnome.org/GNOME/libgweather/-/compare/3.36.1-fixed...3.36.2#9f621eb5fd3bcb2fa5c7bd228c9b1ad42edc46c8) about how it should be used as a compatibility layer, which is what this PR would do, no? It's going to be phased out by 21.05 soon, but for people stuck on 20.09 for now this fixes a broken API.
