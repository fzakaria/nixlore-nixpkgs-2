From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchipfs: support api/v0/get
Date: Wed, 11 Jan 2023 13:09:01 +0000
Message-ID: <136688.c1378726119@nixpkgs.nixlore.dev>
In-Reply-To: <136688@nixpkgs.nixlore.dev>
References: <136688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136688#issuecomment-1378726119
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I tried to do that](https://github.com/Luflosi/nixpkgs/tree/unfinished/try-to-test-fetchipfs) (there are two commits) but gave up because I felt it was too difficult to preserve the hashes if I remember correctly. I think I also couldn't reproduce the [hash of the source code from the hello package](https://github.com/NixOS/nixpkgs/commit/d71833ee36c707717821b7f833587817168b4684#diff-83080343d86eefa6f2dc5fe92f5131a86267717ed97e1d74392d0a002d49ed2cR8) from when fetchipfs was first introduced, so maybe `fetchipfs` is not even reproducible.
The `tar add` / `tar cat` functions are now deprecated in Kubo.

There are many problems with the current state of things (even after applying this PR):
What if the IPFS API is not at localhost:5001 but at localhost:5002 or some-other-host.lan:5001? What if the file specified in the `url` input is already a tar archive? Then the archive is unpacked and repacked for no reason. The `url` input of `fetchipfs` only supports, well..., URLs. What if instead of fetching from a URL, the file should be downloaded from a git repository? Or from an FTP site? I don't like how fetchipfs basically reimplements `fetchurl`, but worse.

I think the whole concept of how things are fetched and unpacked in Nixpkgs needs to be reworked.
What if one wants to `fetchzip` but from IPFS? Do we need `fetchzipipfs`? That seems silly. What if one wants to download a tar archive from a git repo?
I think it would be better to split the downloading and unpacking derivations and to be able to somehow specify multiple alternative fetchers, in case one fails, for example because the file is no longer available. Then one could do things like download a file either from the original website or from an FTP site or from archive.org or from IPFS, based on and where the file is still available and maybe also based on user preference. Then the file could be decompressed and unpacked in a separate derivation. As long as the result is hashed after downloading or after unpacking, it should still work. Hashing after unpacking would require something like nondeterministic floating CA derivations I think. One could even chain multiple unpacking derivations if the file is like a tar archive of a zip or something.
I dislike how fetchgit downloads the entire source code every time. I think it should instead download a (shallow?) clone of the repo and keep it in a cache and fetch from that instead. The git commit or tag still determines the content, just as before. Changing the git commit would then just refresh the cache by downloading only the differences.

But I fear this idea is too crazy and complicated to ever be implemented. So now I am in a state where I dislike how ugly things are currently but don't really know how to improve them without too much effort and without breaking backwards compatibility.
