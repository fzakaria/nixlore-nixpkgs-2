From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Thu, 04 Jun 2020 16:15:15 +0000
Message-ID: <89380.c638957945@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-638957945
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Deduplication with `tar ... | bup split` (which saves whole packages as `tar`s):

Deduplication of the NAR serialisation would be more reasonable, as it is the native format for Nix and might even be better dedupable.
For more efficient distribution something like [zsync](http://zsync.moria.org.uk/) should be investigated, preferably with added support for xz and zstd. Then nix could find a store path by stripping off the hash an matching the package name, compute the diffs based on the zsync-info and download only what is required.

The other issue I have with the tools you mention: They are designed for deduplication during backup. This is much different from deduping the local nix store, where you want to have the store paths accessible. For distribution these tools would need a lot of coordination between client and server.
