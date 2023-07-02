From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Remove fetchurl of SourceForge snapshots
Date: Sun, 02 Jul 2023 14:04:55 +0000
Message-ID: <240866.c1616675182@nixpkgs.nixlore.dev>
In-Reply-To: <240866@nixpkgs.nixlore.dev>
References: <240866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240866#issuecomment-1616675182
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These are niche packages and the hash of their source did not change. Can someone explain OfBorg's high rebuild counts to me?

@endgame, since you asked:
While the hash did not change, the store path did.
`fetchzip`: `/nix/store/06d2xkrl3h1pbyg3m1whz1mvhafqgsqq-source`
`fetchgit`: `/nix/store/82jj7c66cwwp6pf6vi4p97j9isl7a2mq-code-42b3557`

Which is what changes the build graph and thus triggers the rebuild of `sox`.
And a lot of packages directly or indirectly depend on that, thus resulting in a huge amount of rebuilds.

This can be prevented by making this a no-op, by telling `fetchgit` to use `source` instead of `code-42b3557` in the store path.
See https://github.com/NixOS/nixpkgs/pull/240766#discussion_r1248976876 and the follow-up #241106 :)

Thank you for your contribution nonetheless!
