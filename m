From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Document and test handling of socket-activated services
Date: Sat, 26 Feb 2022 00:50:46 +0000
Message-ID: <161838.r894338451@nixpkgs.nixlore.dev>
In-Reply-To: <161838@nixpkgs.nixlore.dev>
References: <161838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161838#pullrequestreview-894338451
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Found a flaw :cry: This will break services where `ExecStop` relies on still having the old `etc`.

I'm not confident that this can be fixed without fixing systemd or mutating the old units. We really need to inhibit the old service start; otherwise it seems we'll have to introduce new corner cases.
