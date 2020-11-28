From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cadvisor loggs error: "zfs": executable file not found in $PATH
Date: Sat, 28 Nov 2020 21:07:03 +0000
Message-ID: <105139.c735290570@nixpkgs.nixlore.dev>
In-Reply-To: <105139@nixpkgs.nixlore.dev>
References: <105139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105139#issuecomment-735290570
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it in my configuration by adding zfs to the service path:
`systemd.services.cadvisor.path = [ pkgs.zfs ];`

In case this should be fixed in nixpkgs, I can provide a patch for either the service or the package, depending on which is the correct/best solution.
