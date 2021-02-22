From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Mon, 22 Feb 2021 21:05:04 +0000
Message-ID: <113716.c783673892@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-783673892
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the config passed via `-I` in the end. When you modify this network now in e.g. a CLI or GUI interface, it will be *copied* to `/etc/wpa_supplicant`. Since the list of known SSIDs is a linked list internally, the modified value will take precedence over the one from your NixOS config. And due to that property, the idea of using `-I` for declarative config rather than `-c` isn't a good one.
