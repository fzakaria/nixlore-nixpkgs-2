From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move systemd-lib.nix and systemd-unit-options.nix into utils
Date: Sat, 20 Nov 2021 22:59:37 +0000
Message-ID: <146815.c974723438@nixpkgs.nixlore.dev>
In-Reply-To: <146815@nixpkgs.nixlore.dev>
References: <146815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146815#issuecomment-974723438
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One minor concern I have for this PR was that I struggled for a little while with an infinite recursion issue. Turns out my issue was putting `with systemdUtils.lib;` *after* `with lib;`. If you put it *before*, then name resolution for e.g. `config = mkIf` will check `lib.mkIf` first, and not the unprepared `utils` expression (the module system is quirky like this).

I was thinking about removing all the uses of `with` on these attrsets just to discourage people from making the same mistake by looking at this code as an example of using `systemdUtils`. Would that be worthwhile? The `networkd` module could be a chore to do this to...
