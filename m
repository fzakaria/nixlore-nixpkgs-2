From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix build fails with logrotate config check error
Date: Fri, 08 Jul 2022 22:15:30 +0000
Message-ID: <180734.c1179401240@nixpkgs.nixlore.dev>
In-Reply-To: <180734@nixpkgs.nixlore.dev>
References: <180734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180734#issuecomment-1179401240
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm for the workaround first, I have tried `services.logrotate.checkConfig = false` and it works properly for me, I don't see why it wouldn't work -- something must make that it's not set? I'm not sure if you can e.g. print the value through repl somehow...

for the bug itself (please copy/paste the text instead of screenshots!), that must bedue to sandbox = no, which means it'll try to run on the real system where the builder doesn't have permission to /var/lib/logrotate.status for obvious reason. we can make it use a different path with e.g. `-s /tmp/logrotate.status`
Could you try https://github.com/NixOS/nixpkgs/pull/180778 ?
