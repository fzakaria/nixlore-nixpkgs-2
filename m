From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Mon, 24 Oct 2022 03:47:59 +0000
Message-ID: <197478.r1152510288@nixpkgs.nixlore.dev>
In-Reply-To: <197478@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#pullrequestreview-1152510288
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So the change I want to try here is using `fetchurl` and `postFetch` to not only get the lockfile from crates.io, but collapse it into a single FOD to take advantage of caching.

Essentially, use `fetchurl` on `https://crates.io/api/v1/crates/${pname}/${version}/download`, with `downloadToTemp` set to true, and do something like `tar xzf $downloadedFile ${pname}-${version}/Cargo.lock; mv */Cargo.lock $out` in `postFetch`:

```nix
fetchurl {
  name = "Cargo.lock";
  url = "https://crates.io/api/v1/crates/${pname}/${version}/download";
  downloadToTemp = true;
  postFetch = ''
    tar xzf $downloadedFile ${pname}-${version}/Cargo.lock
    mv */Cargo.lock $out
  '';
}
```

Then, copy this into the source in `postPatch` and `cargoUpdateHook`, which should then allow us to run tests while not having to include the lockfile.
