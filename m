From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 22:44:46 +0000
Message-ID: <107798.c751886714@nixpkgs.nixlore.dev>
In-Reply-To: <107798@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#issuecomment-751886714
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Thanks for your review! I think this PR is probably easier to review and get merged if I split it into a number of smaller ones:

1. Use the systemd unit provided by upstream (well, the consul website) and move to dynamic user creation.
1. Replace the `ip` usage with `go-sockaddr` templates.
1. Deprecate `extraConfig(Files)?` in favor of `settings(Files)?`
1. Remove the interface config altogether.
1. Optionally remove the directory usage (I personally don't mind keeping that)
