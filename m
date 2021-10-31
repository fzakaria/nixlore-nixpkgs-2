From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Sun, 31 Oct 2021 19:32:54 +0000
Message-ID: <141240.c955778933@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#issuecomment-955778933
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't think it's a good idea to put the OLC database in /etc. If we really need a read-only configuration, we could just use a derivation to build it. Putting things in /etc just feels.. awkward. Afaik, the reason for most of the programs that write their configuration to /etc to do so is that they support hot reloading (which is not possible without putting the configuration file in a fixed location).

That's a good approach, can we move the current `preStart` script into a derivation? That sounds like it would fit the Nix-managed (i.e. readonly) use case. Then the OLC-enabled config can live in `/var`, and the fixed output in the NIx store.
