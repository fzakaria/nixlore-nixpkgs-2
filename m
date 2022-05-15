From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: add bind_interface listener option, fix assertion messages
Date: Sun, 15 May 2022 01:05:37 +0000
Message-ID: <172983.c1126836054@nixpkgs.nixlore.dev>
In-Reply-To: <172983@nixpkgs.nixlore.dev>
References: <172983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172983#issuecomment-1126836054
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed, the test only checks whether `bind_interface` does something that looks roughly correct (picking addresses from the given interface and listening on those). checking whether mosquitto behaves *exactly* as the docs say would belong in the mosquitto test suite, here we only check whether everything is hooked up correctly that `bind_interface` can work at all. (eg at first we hadn't allowed the AF_NETLINK yet, so the server just didn't start with that setting given)
