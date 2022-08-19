From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinentry-mac: 0.9.4 -> 1.1.1.1
Date: Fri, 19 Aug 2022 10:55:30 +0000
Message-ID: <176203.c1220536451@nixpkgs.nixlore.dev>
In-Reply-To: <176203@nixpkgs.nixlore.dev>
References: <176203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176203#issuecomment-1220536451
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, but there don't seem to be any other options:

* Removing pinentry-mac from Hydra is problematic because it's popular and affects too many existing packages in Nixpkgs
* Holding off updates indefinitely is especially problematic for security-related software

This means we have to generate the nib files somehow, but that's not practically possible without using ibtools from XCode, which in turn can't be done from within the sandbox.

It's not great, but at least in the case of pinentry-mac the binaries are only 70 KB total. Judging by the release history, updates are infrequent too.
