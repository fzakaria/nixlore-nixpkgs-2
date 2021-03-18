From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Thu, 18 Mar 2021 20:58:25 +0000
Message-ID: <115857.rc597237722@nixpkgs.nixlore.dev>
In-Reply-To: <115857.rc593554815@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev> <115857.rc593554815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#discussion_r597237722
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
> @@ -130,6 +132,51 @@ def extract(self):
> [...]
> +    mtime: 'mtime' of the added layer tarballs.
> +    """
> +    if from_image is None:
> +        print("No 'fromImage' provided", file=sys.stderr)
> +        return []
> +
> +    with tempfile.TemporaryDirectory() as base_layers:
> +        tarfile.open(from_image).extractall(base_layers)

The tarfile module presents a random-access interface to tarfiles, whereas tar files in general do not support random access, because they don't have an index and the data typically comes from a stream without random access (because of compression (or types I guess ;) ) ).
So if I understand the code correctly, we'll need two passes if we don't want to write to the filesystem. In the first pass, we only keep the `manifest.json` (probably easiest to use `TarFile.getmember`); in the second pass we stream the layers we need using TarFile.next() exclusively.
I'm basing this solely on the `tarfile` docs and general knowledge about tar and constant-memory streaming. Sadly the python docs don't document anything about performance or memory side effects, so if a lot of caching happens implicitly, `TarFile.getmember` may be a stupid recommendation. idk. `TarFile.next` seems like a low level method at least. I guess.

TBH I don't think the current read + write + read is much worse than read + read and optimizing it to be read + read will make the code a bit harder to follow.
