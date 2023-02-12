From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx: use github source & enable many more tests
Date: Sun, 12 Feb 2023 20:37:37 +0000
Message-ID: <214990.r1294780558@nixpkgs.nixlore.dev>
In-Reply-To: <214990@nixpkgs.nixlore.dev>
References: <214990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214990#pullrequestreview-1294780558
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I use nix-shell to debug broken builds, running (roughly): `nix-shell -A python3Packages.onnx; unpackPhase; cd source; patchPhase; configurePhase; setuptoolsBuildPhase`, but this PR breaks that flow with the error message

```
/nix/store/r2b9k28c6aghczpqfvh71y9xavm7rr68-binutils-2.39/bin/ld: warning: libz.so.1, needed by /nix/store/qnnpqln7cx726mfnx8348yil8jbk4l2k-protobuf-3.21.12/lib/libprotobuf.so, not found (try using -rpath or -rpath-link)
```
during the build phase. Is it possible to get that working again (am I missing a step in the nix-shell flow? or is there some quirk of nix-shell that makes it not work)?

Not essential but would be handy.

Reviewed-by: acairncross <acairncross@users.noreply.github.com>
