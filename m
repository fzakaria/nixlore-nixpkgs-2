From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan5 # error: cannot download brscan5-1.2.6-0.amd64.deb from any mirror - curl: (22) The requested URL returned error: 404
Date: Sat, 19 Mar 2022 21:30:25 +0000
Message-ID: <164840.c1073114746@nixpkgs.nixlore.dev>
In-Reply-To: <164840@nixpkgs.nixlore.dev>
References: <164840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164840#issuecomment-1073114746
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-free derivations aren't cached by cache.nixos.org. That means that any user of this module will try to download directly from Brother's servers instead of the cache. Unfortunately, that means that if Brother yoinks a release (as they did with 1.2.6-0), that this module breaks.

[This was already updated once in nixos-unstable](https://github.com/NixOS/nixpkgs/pull/149497), where version 1.2.7-0 is being used, but it now seems that that version has been pulled as well...
