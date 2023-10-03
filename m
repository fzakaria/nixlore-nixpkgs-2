From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Tue, 03 Oct 2023 11:36:11 +0000
Message-ID: <258571.c1744781044@nixpkgs.nixlore.dev>
In-Reply-To: <258571@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1744781044
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This runs the switch script in a cleaner environment, which _may_ break scripts that relied on the dirty environment that we used to have. Could you add a release note about this?

I added a new environment variable `NIXOS_IGNORE_SYSTEMD_RUN` that once set will skip `systemd-run` (the same as when we find that `systemd-run` is not working). I think this should cover the cases where someone may want to keep their environment "dirty" during the switch.

WDYT @roberth ?

Edit: also documented the new environment variable in the manpage.
