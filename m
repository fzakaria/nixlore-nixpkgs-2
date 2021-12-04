From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: Remove the confdir configure option (fix #121088)
Date: Sat, 04 Dec 2021 15:40:13 +0000
Message-ID: <121247.r823278597@nixpkgs.nixlore.dev>
In-Reply-To: <121247@nixpkgs.nixlore.dev>
References: <121247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121247#pullrequestreview-823278597
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Wait, no, sorry, I think we need to keep the `-c` option though? If I am reading the code correctly, if `-c` is given, the daemon will go read config from this file, but if it is not given, it will go and read everything from `confdir`.

So, if you remove this option, then `readerConfig` written by the NixOS module will not be used in any way.

I think the confusion comes from the pcsclite documentation being entirely wrong and misleading in that `/etc/reader.conf` has no special significance for the code and won’t be ever tried, unless explicitly given as `-c`.
