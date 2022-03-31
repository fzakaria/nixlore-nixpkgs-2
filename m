From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Thu, 31 Mar 2022 22:58:42 +0000
Message-ID: <161570.c1085211394@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1085211394
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the time I did not want to separate into a checkNativeBuildInputs (just enabling strictDeps was already quite the effort). By now, I think we should go that way. It's quite some work, updating all Python expressions, but it is fairly simple.

Yay! Very glad to hear this.

@symphorien so in conjunction with my previous comment, @FRidh is right. Many things which are `checkInputs` should *indeed* remain `checkInputs` and not become `nativeCheckInputs`.

https://github.com/NixOS/nixpkgs/pull/53440 has some more info. The emulators stuff I think at least is a good thought experiment.
