From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: allow any reasonable length of build ID
Date: Sat, 25 Feb 2023 16:52:41 +0000
Message-ID: <146275.c1445157675@nixpkgs.nixlore.dev>
In-Reply-To: <146275@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275#issuecomment-1445157675
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps not a solution but: you can get `lld` to produce longer `build-id`s with `--build-id=md5`, `--build-id=uuid`, `--build-id=sha1`:
```console
[nix-shell:~]$ nix-shell --expr "with (import <nixpkgs> {}); (mkShell.override { stdenv = pkgsLLVM.stdenv; }) {}" --run '$CC -Wl,--build-id=fast -xc - <<<"int main() { }" -o test; $READELF -n test | grep Build'
    Build ID: 8903a1c09635bcb6

[nix-shell:~]$ nix-shell --expr "with (import <nixpkgs> {}); (mkShell.override { stdenv = pkgsLLVM.stdenv; }) {}" --run '$CC -Wl,--build-id=md5 -xc - <<<"int main() { }" -o test; $READELF -n test | grep Build'
    Build ID: f10ec65cd2789197314b9025851c6b18

[nix-shell:~]$ nix-shell --expr "with (import <nixpkgs> {}); (mkShell.override { stdenv = pkgsLLVM.stdenv; }) {}" --run '$CC -Wl,--build-id=sha1 -xc - <<<"int main() { }" -o test; $READELF -n test | grep Build'
    Build ID: f0793470c0198f9f167186a1a0e15b7c60cb2e68

[nix-shell:~]$ nix-shell --expr "with (import <nixpkgs> {}); (mkShell.override { stdenv = pkgsLLVM.stdenv; }) {}" --run '$CC -Wl,--build-id=uuid -xc - <<<"int main() { }" -o test; $READELF -n test | grep Build'
    Build ID: 8a00108ec7d22857a47b23eba1f481ee
```
(I haven't done any benchmarking but I believe `fast` uses xxhash so there's presumably some perf cost to using `sha1`, `md5` instead of it; `uuid` is just random so we probably don't want to use it for the sake of reproducibility)

---

Maybe we can change this:
https://github.com/NixOS/nixpkgs/blob/1a276245b4189d74a2b2b3bb79c9fb566a88d389/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L233-L237

to use `--build-id=sha1` (seems to be what GNU `ld` defaults to; it also accepts `--build-id=sha1`)

---

`lld` and GNU `ld` also let you specify an ID to use manually with `--build-id=0x.....` (with the requirement that you have an even number of digits), maybe we could use the derivation's out base hash here? Downside is that all binaries in a derivation will have the same build-id which seems unacceptable.
