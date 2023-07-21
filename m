From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Fri, 21 Jul 2023 11:54:17 +0000
Message-ID: <234672.c1645463764@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1645463764
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after disabling those tests, some more tests failed, I traced those back to this method
https://github.com/bluejekyll/trust-dns/blob/bf04bc8d3efec41d29cf558416b3dbed2d26ae02/crates/resolver/src/system_conf/unix.rs#L29
The tests, expect something in `/etc/resolv.conf`, and not finding anything fails just about half of the tests.

I've disabled the tests for now, but someone with more networking knowledge should know how to enable those again.
