From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: Remove the confdir configure option (fix #121088)
Date: Fri, 30 Apr 2021 09:55:59 +0000
Message-ID: <121247.c829982957@nixpkgs.nixlore.dev>
In-Reply-To: <121247@nixpkgs.nixlore.dev>
References: <121247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121247#issuecomment-829982957
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `enable-confdir` was there all along - even before #97440. The issues are:

Indeed, but its usage remains incorrect, AFAICT. As per `configure --help`, it's meant to tell pcsclite which directory contains all its config files, and only its config files. This cannot be `/etc`. 

> 1. pcsclite goes off on its own if it cannot read proper config from /etc/reader.conf and tries everything else in that directory.  This is just bananas. 

I cannot reproduce this behavior with my patch applied.  

> If we _don't_ specify it, it will default to $out/etc which while it doesn't blow up, is just pointless. 

How do you observe that? The default value for `confdir` is `/etc/reader.conf.d`, which makes perfect sense. 

> 2. the policykit files aren't registered properly.

This is not the point of this PR. I've addressed the PolicyKit issue in #121246.
