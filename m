From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: fix xcb plugin issue
Date: Tue, 04 Apr 2023 10:50:00 +0000
Message-ID: <220767.c1495754449@nixpkgs.nixlore.dev>
In-Reply-To: <220767@nixpkgs.nixlore.dev>
References: <220767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220767#issuecomment-1495754449
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the error you're running into is wayland-specific, and syncplay launches fine without this on X.

I can confirm under a minimal wayland setup we need this for it to launch, and that this change works.

One other thing to note: This launches it under Xwayland. We could probably get it to launch under native wayland by including qt5.qtwayland as well (as you can find various other packages doing). I haven't tested this though.

Either way, this looks good to me! Appreciated!
