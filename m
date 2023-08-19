From: "vtechev" <vtechev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Package ... is marked as insecure" messages could be more actionable
Date: Sat, 19 Aug 2023 00:58:54 +0000
Message-ID: <209804.c1684623488@nixpkgs.nixlore.dev>
In-Reply-To: <209804@nixpkgs.nixlore.dev>
References: <209804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209804#issuecomment-1684623488
X-GitHub-Login: vtechev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this yesterday, and eventually got to the bottom of it this way:
1) `nix path-info -r /run/current-system | grep` to find the path for the offending package
  a) It may be necessary to add the `--extra-experimental-features nix-command` flag to `nix path-info` - you'll get an error telling you as much if you do
2) `nix-store -q --referrers <path from previous step>` to list the packages that depend on the offending package

With python2 there can be a lot in that list since there will probably be python libs installed too. In my case, the root cause turned out to be `nixops`, which somehow hasn't migrated to python3 yet.

You may have to use some judgment to determine what stuff from the list can be safely filtered out. Also it's conceivable that you would need to repeat this several times before you found your way to an actual package you requested, if there is more of a tree of dependencies.
