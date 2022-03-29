From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `wait-online` options
Date: Tue, 29 Mar 2022 08:19:53 +0000
Message-ID: <166142.c1081571058@nixpkgs.nixlore.dev>
In-Reply-To: <166142@nixpkgs.nixlore.dev>
References: <166142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166142#issuecomment-1081571058
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> might it make sense to split the options into two sections, one that applies to all interfaces and one that applies to individual interfaces? the acme module uses this scheme for configuring certificate properties and seems possibly useful here, eg to configure that a wired interface should be online quickly while a wireless one may take a while.

I don't know, I think I'd be willing to add that complexity if there was any indication that anyone is actually using the per-interface units. By default nothing depends on them.

I think a variety of use cases for them is already covered by `systemd.network`'s `RequiredForOnline` and `RequiredFamilyForOnline` options.

---

Added release notes.
