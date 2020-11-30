From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Mon, 30 Nov 2020 08:41:14 +0000
Message-ID: <105354.c735641923@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-735641923
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this problem also appears when nscd is restarted. So we would need not to restart it.

We could mark it "never restart" just like `dbus`. Though that's not very nice.

Another option would be to make `nscd` socket-activatable. Systemd would then buffer the requests during restarts. But I don't think that code exists upstream yet and quite frankly the `nscd` upstream code is quite messy and I'm very afraid to touch it.
