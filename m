From: "0x715C" <0x715C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lapce segfaults when opening a file or folder
Date: Tue, 20 Sep 2022 23:57:15 +0000
Message-ID: <191563.c1253031042@nixpkgs.nixlore.dev>
In-Reply-To: <191563@nixpkgs.nixlore.dev>
References: <191563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191563#issuecomment-1253031042
X-GitHub-Login: 0x715C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain the magic for that patch? @0x715C

I figured out the github link from reading [this](https://stackoverflow.com/questions/6188591/download-github-pull-request-as-unified-diff) and [this](https://docs.github.com/en/pull-requests/committing-changes-to-your-project/viewing-and-comparing-commits/comparing-commits). I don't think the .diff bit is documented on github.
 I don't recommend pushing expressions with these links in them to nixpkgs, but it's fine to quickly check if something will work.
MinusGix has a [merged pull](https://github.com/lapce/lapce/pull/957) to lapce/master, that's where I found the commit sha 36c0eb5.
Could use `https://github.com/lapce/lapce/pull/957.diff` as the url instead, but if the feature branch is force pushed it could invalidate the cargoHash and the fetchurl sha will not match.

I tried https://github.com/NixOS/nixpkgs/issues/189571#issuecomment-1252609999, it fixes the crash but it's missing gnome icons. Maybe this can be fixed with `--prefix XDG_DATA_DIRS : "${prev.hicolor-icon-theme}/share"`, from reading [manual](https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-hooks).
