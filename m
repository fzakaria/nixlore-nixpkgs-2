From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns support for nss does not work when networkd is enabled
Date: Sun, 04 Oct 2020 04:22:11 +0000
Message-ID: <98050.c703200166@nixpkgs.nixlore.dev>
In-Reply-To: <98050@nixpkgs.nixlore.dev>
References: <98050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98050#issuecomment-703200166
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the problem is that `mdns_minimal` is after `resolve`. It used to work right until the config was split up into multiple modules in #87016, which messed up the order. `mkOrder` can be used to fix it.
