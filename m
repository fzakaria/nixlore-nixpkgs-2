From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Tue, 08 Feb 2022 21:42:27 +0000
Message-ID: <158034.c1033089845@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#issuecomment-1033089845
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for a module like this it could go either way. if the default is `{}` but the example lists how to get a good default wordlist then an enable option might not be necessary, but then again if the default is applicable to almost everyone an enable option is easier to use. if that's the case it may even make sense to pare the module down even further, so that it only sets `WORDLIST` (ie, provides options `environment.wordlist.enable` and `environment.wordlist.sources`).

really depends on how extensible this needs to be to fit most people. personally i'd guess that the last option here (enable + sources) is sufficient, but we don't use wordlists at all so that's not an opinion worth a whole lot.
