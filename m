From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unifi: add deprecation warning for openPorts
Date: Mon, 13 Dec 2021 02:43:59 +0000
Message-ID: <150248.c992058358@nixpkgs.nixlore.dev>
In-Reply-To: <150248@nixpkgs.nixlore.dev>
References: <150248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150248#issuecomment-992058358
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's also an option, but aliasing the option and warning if it's not set to anything explicitly seems like it'd make a smoother transition. existing configs would continue to work without changes for a while and just warn that openPorts has been renamed and openFirewall isn't explicitly set true. having two options that must be consistent would require people to set *two* options for the transitional period, and when (if? what's the removal period for renamed options?) we remove openPorts their config would break again.

if that's not an important consideration for you then we're just as fine to remove openPorts outright in favor of openFirewall with a changed default.
