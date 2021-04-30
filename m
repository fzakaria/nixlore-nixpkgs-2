From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: Remove the confdir configure option (fix #121088)
Date: Fri, 30 Apr 2021 09:34:28 +0000
Message-ID: <121247.c829970878@nixpkgs.nixlore.dev>
In-Reply-To: <121247@nixpkgs.nixlore.dev>
References: <121247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121247#issuecomment-829970878
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `enable-confdir` was there all along - even before https://github.com/NixOS/nixpkgs/pull/97440. The issues are:

1. pcsclite goes off on its own if it cannot read proper config from /etc/reader.conf and tries everything else in that directory. This is just bananas. If we *don't* specify it, it will default to $out/etc which while it doesn't blow up, is just pointless. The best way to deal with this is just to specify a file inside nix store which we generate and then reference that in ExecStart (this way we can also drop the restartTrigger).
   
2. the policykit files aren't registered properly.

This PR doesn't address either issue.
