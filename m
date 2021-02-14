From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Sun, 14 Feb 2021 13:41:58 +0000
Message-ID: <112145.c778779727@nixpkgs.nixlore.dev>
In-Reply-To: <112145@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-778779727
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see from the Acme module how you would ever end up with a .well-known folder owned by root. All the services run as acme user and whatever configured group (nginx in your case). Even without the chown, this would cause lego to fail down the line. Can you check for systemd tmpfiles rules associated with that directory? As of this PR, there are none from the Acme module. You can use this command: `systemd-tmpfiles --cat-config | grep .well-known`
