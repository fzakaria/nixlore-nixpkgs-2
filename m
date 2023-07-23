From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Sun, 23 Jul 2023 02:23:02 +0000
Message-ID: <234672.c1646725775@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1646725775
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding the module, I haven't started, Mauro was nice enough to point us to a pre-existing systemd service file at https://github.com/stalwartlabs/mail-server/blob/main/resources/systemd/stalwart-mail.service

I'd be happy to review and test a PR if you wanted to make the module contribution.
I haven't looked at how secrets are handled, but it's usually a problem with most binaries that take a secret as an environment variable or as plain text. The ideal path for supporting secrets with nixos goes through LoadCredentials , but it usually requires upstreaming reading secrets from path. (I don't know how stalwart handles secrets, it might be good from the get go, just sharing a potential pitfal).
