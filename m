From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Sun, 13 Dec 2020 18:51:39 +0000
Message-ID: <103121.c744051492@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-744051492
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try running `systemd-tmpfiles --clean`, `systemd-tmpfiles --create` and try again? Failing that, can you set `serviceConfig.PrivateTmp = false;` and see if that works at all? I still believe the issue here is outside of the acme module. It must have something to do with `/run/systemd/unit-root/tmp/` not existing for some reason.
