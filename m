From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: do not allow underscores in hostname
Date: Wed, 20 Oct 2021 03:05:20 +0000
Message-ID: <138978.c947279675@nixpkgs.nixlore.dev>
In-Reply-To: <138978@nixpkgs.nixlore.dev>
References: <138978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138978#issuecomment-947279675
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not yet understand if somebody can confirm that it's impossible to fix (or work-around) problems downstream while using dns labels.

EDIT:
Actually there is an almost mandatory argument **not** to restrict/loosen `networking.hostName` further, and that's the "`networking.`" part.

From: https://datatracker.ietf.org/doc/html/rfc1035
```
<label> ::= <letter> [ [ <ldh-str> ] <let-dig> ]
<ldh-str> ::= <let-dig-hyp> | <let-dig-hyp> <ldh-str>
<let-dig-hyp> ::= <let-dig> | "-"
<let-dig> ::= <letter> | <digit> 
```
Looks like `_` has to go.
