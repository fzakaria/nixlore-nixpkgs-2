From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan service: use powerUpCommands
Date: Tue, 20 Apr 2021 14:12:41 +0000
Message-ID: <97362.c823307947@nixpkgs.nixlore.dev>
In-Reply-To: <97362@nixpkgs.nixlore.dev>
References: <97362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97362#issuecomment-823307947
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon the problem with this simple systemd service is that if you use wol for wake from suspend, you need to run the command again after everytime the system gets out of suspend; which is something powerUpCommand does.

For the initial post-boot run, it is indeed run pretty early (at the end of bootStage2, before the main systemd kicks in with networking and everything) -- I've personally not had a problem with network not being ready, do you get an error or did you just notice wol is not actually enabled? That might be hardware/driver dependent, in which case an extra after network.target service might be good for safety... Better activate wol twice than none :|
