From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add an option for ExecCondition
Date: Fri, 12 Nov 2021 09:40:21 +0000
Message-ID: <142606.c966960514@nixpkgs.nixlore.dev>
In-Reply-To: <142606@nixpkgs.nixlore.dev>
References: <142606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142606#issuecomment-966960514
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this have any benefits over `serviceConfig.ExecCondition`?

The thing is, `script` is e.g. only a historical artifact from a past where NixOS used upstart. Also, it's IIMHO not a nice thing to use these options since most things are one-liners (that can be split over multiple lines in `.service`-files) that are now written to its own store-path which introduces another level of indirection. This means that when I e.g. run `systemctl cat foo.service`, I only see a store-path for `Exec*`-settings rather than what's actually happening.

In all other cases I don't see what's wrong with `${pkgs.writeShellScript "foo" "bar"}`.
