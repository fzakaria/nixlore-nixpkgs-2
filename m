From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: unconditionally build with dsearch lookups enabled
Date: Sun, 01 Nov 2020 17:54:24 +0000
Message-ID: <102217.c720126459@nixpkgs.nixlore.dev>
In-Reply-To: <102217@nixpkgs.nixlore.dev>
References: <102217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102217#issuecomment-720126459
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dsearch is one of the mechanisms that is a completely standalone C implementation shipped by exim and doesn't include any external libraries. Plus the whole tainting changes make it crucial to have IMO (I use it to find the appropriate DKIM key on disk - which broke when coming from Ubuntu because of the newer security changes).

It's unfortunate that exim coped out on the whole question of standard feature set. I'd caution against equating "very complex exim configs" - which NixOS currently sidesteps completely with its "bring your own config" setup - with build time feature config. Debian does ship two flavors (light and heavy) and even has some support in the source package to do custom builds.

The light build includes cdb, dsearch, passwd, and oddly enough NIS. All of these are implemented using just glibc and don't pull in extra dependencies. Heavy is simply everything and I think NixOS' current setup of allowing to pull in specific backends makes way more sense here.

The current approach of letting users introduce conditionals beyond what's implementable without additional dependencies seems fine to me. I don't think dsearch should be subjected to that, precisely because it's completely self-contained.
