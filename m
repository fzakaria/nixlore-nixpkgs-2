From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-daemon systemd unit security
Date: Mon, 18 Oct 2021 00:05:44 +0000
Message-ID: <141991.c945222597@nixpkgs.nixlore.dev>
In-Reply-To: <141991@nixpkgs.nixlore.dev>
References: <141991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141991#issuecomment-945222597
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SystemD Documentation: https://www.freedesktop.org/software/systemd/man/systemd.exec.html

Currently, most of the services on NixOS are UNSAFE or EXPOSED.  Safe in this context means score <4.0 (OK).  (I couldn't find any doc on that, man doesn't say which score is OK, just says scores between 0 and 10, my system has a services with 4.0-OK). Anyway, nix-daemon is a single point of failure for all deployed instances, drawing a perimeter is a wise action. I believe its better to start hardening mostly used services.
