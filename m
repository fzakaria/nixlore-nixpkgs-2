From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: userscripts in qutebrowser don't see full python environment
Date: Sat, 10 Dec 2022 14:11:35 +0000
Message-ID: <204752.c1345273136@nixpkgs.nixlore.dev>
In-Reply-To: <204752@nixpkgs.nixlore.dev>
References: <204752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204752#issuecomment-1345273136
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a general and expected behavior of NixOS: installing a package shouldn't affect how other packages work. If you want to make some python library available inside qutebrowser you should use `qutebrowser.overrideAttrs` and add it to `propagatedBuildInputs`.

Anyway, unless you're trying to write your own userscript, readability-lxml and the readability userscript are already part of qutebrowser, so you shouldn't have to do this.
