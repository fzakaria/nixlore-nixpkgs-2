From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build jellyfin from source, jellyfin: 10.7.2 -> 10.7.5
Date: Sat, 24 Apr 2021 09:36:15 +0000
Message-ID: <120344.c826065260@nixpkgs.nixlore.dev>
In-Reply-To: <120344@nixpkgs.nixlore.dev>
References: <120344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120344#issuecomment-826065260
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this! I think having a built from source Jellyfin is much better than downloading official releases.

A couple of concerns, though:

1. I know next to nothing in C#, so I fear that the package is going to surpass my knowledge. I'll still help however I can, though.

2. I think adding the jellyfin 10.5 variant was a mistake on my part in retrospect, sorry about that.

The reason is that Jellyfin doesn't have a 10.5 release channel, so this is just a sitting unsupported package.

What's more is that there recently was a security advisory for Jellyfin <10.7.0, so I think we really should be removing that, and backport the latest Jellyfin. I'm not saying this is the PR that should be backported, since it's still a draft, but I'm just opening the discussion to see if anyone has concerns. The original reason why I suggested keeping 10.5 is that upstream mentioned in their Changelog that they made some incompatible changes in their database layout, and recommended backuping the database, and I wanted a way for end-users to have a way to do that before upgrading.

But for NixOS master, I think we should definitely remove the 10.5 variant, it should also simplify some things in this PR.

3. Not really an issue in this PR per-se, but I think a lot of the build process could be automated: I think we should have a C# builder. I see a lot of duplicated code over a couple of Nix packages (ryujinx, osu-lazer, WasabiBackend, ...), and I think this is something that could gain a lot by getting central attention.

4. It seems the Mono segfaulted for the aarch64 architecture. Can anyone reproduce this? Should we put the package as broken for aarch64?

Otherwise, nix-review builds fine, test executes fine, and quick testing shows that the server seems to run great :tada:
