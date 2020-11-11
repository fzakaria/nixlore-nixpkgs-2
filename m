From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmpk: 0.5.1 -> 0.7.2
Date: Wed, 11 Nov 2020 16:11:06 +0000
Message-ID: <102521.c725512487@nixpkgs.nixlore.dev>
In-Reply-To: <102521@nixpkgs.nixlore.dev>
References: <102521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102521#issuecomment-725512487
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Drumstick plugins dir is supposed to be added to the search path [here](https://sourceforge.net/p/drumstick/code/471/tree/trunk/library/rt/backendmanager.cpp#l125). I have not checked why it does not work, but I've noticed a workaround [above](https://sourceforge.net/p/drumstick/code/471/tree/trunk/library/rt/backendmanager.cpp#l116) — executable-relative lookup. To exploit it, add `ln -s ${drumstick}/lib $out` to vmpk `postInstall` (and add libpulseaudio to drumstick `buildInputs`).
