From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Sun, 05 Dec 2021 15:52:11 +0000
Message-ID: <148637.c986254289@nixpkgs.nixlore.dev>
In-Reply-To: <148637@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#issuecomment-986254289
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this also needs to be added to the networkd backend and tested for both backends

Added systemd back-end and tested with both.  Some small changes I've made atop of your comments:

 - I've renamed `gretun` to `gre`.  This is consistent with how other tools call this mode and it claens up the code from translating `gretun` -> `gre`.
 - I'm using `hasPrefix "gre"` to check whether the virtual type is GRE.

Still **todo**: Add interface bind option.
