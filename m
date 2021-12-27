From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move systemd-lib.nix and systemd-unit-options.nix into utils
Date: Mon, 27 Dec 2021 00:38:13 +0000
Message-ID: <146815.c1001265594@nixpkgs.nixlore.dev>
In-Reply-To: <146815@nixpkgs.nixlore.dev>
References: <146815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146815#issuecomment-1001265594
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lol, turns out this broke eval internally for all our systems on the unstable channel, because we have some cursed code that does `systemdLib = import "${modulesPath}/system/boot/systemd-lib.nix" { inherit config lib pkgs; };` @dasJ 

Edit: changed it to `systemdLib = if utils ? systemdUtils then utils.systemdUtils.lib else import "${modulesPath}/system/boot/systemd-lib.nix" { inherit config lib pkgs; };` for added cursedness.
