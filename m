From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Fix working directory in documentation
Date: Mon, 14 Aug 2023 07:36:52 +0000
Message-ID: <248554.c1676825733@nixpkgs.nixlore.dev>
In-Reply-To: <248554@nixpkgs.nixlore.dev>
References: <248554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248554#issuecomment-1676825733
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having a look again at the `create-builder` script, it looks like I missed the `virtualisation.darwin-builder.workingDirectory` option:

https://github.com/NixOS/nixpkgs/blob/f4c11b80885cbb150f98056d68c813179ca0d31b/nixos/modules/profiles/macos-builder.nix#L61-L64

https://github.com/NixOS/nixpkgs/blob/f4c11b80885cbb150f98056d68c813179ca0d31b/nixos/modules/profiles/macos-builder.nix#L144-L149

Seems like instead of setting the `WorkingDirectory` in the `launchd` daemon, we should set `virtualisation.darwin-builder.workingDirectory`
