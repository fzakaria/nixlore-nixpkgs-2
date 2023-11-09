From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-tools: adb: failed to check server version: protocol fault
Date: Thu, 09 Nov 2023 15:11:24 +0000
Message-ID: <253093.c1804017531@nixpkgs.nixlore.dev>
In-Reply-To: <253093@nixpkgs.nixlore.dev>
References: <253093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253093#issuecomment-1804017531
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me neither and I do not know; I'm a user of ADB just like you.

I suspect start-server is intended for ensuring there is a server up, not running the actual server process. Internally it probably forks `adb server` into the background but I don't think it will attempt to start a new adb server when there already is one while `adb server` certainly will.

What I also suspect is happening is that `adb start-server` doesn't pass through the `-a` flag properly; making your adb server not actually listen to outside connections.

Given that I experienced the exact same issue with the regular binary distribution of `adb` outside of Nix, this isn't our bug.
