From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtual-ans: init at 3.0.2c
Date: Sat, 22 Aug 2020 16:31:39 +0000
Message-ID: <90624.c678661729@nixpkgs.nixlore.dev>
In-Reply-To: <90624@nixpkgs.nixlore.dev>
References: <90624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90624#issuecomment-678661729
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've shortened and improved the removal logic, so that it should automatically work if darwin is ever enabled.

As it stands it will needlessly keep `START_LINUX_X86` if the architecture is 86_64, but at 440 bytes, I'm not too bothered, compared to `START_WINDOWS/MACOS.app` which weigh around 2M each.

It would be more important to get rid of `bin/pixilang_linux_x86{,_64}` when unused, as these also occupy around 2M each. (It looks like the useful total for any single architecture is about 12M, so they increase the size of the package by a useless 17% on Linux and 33% on Darwin.)
