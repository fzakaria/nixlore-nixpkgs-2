From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl: Trivial binaries built with musl will fault on nixos
Date: Thu, 30 Jul 2020 22:50:01 +0000
Message-ID: <94228.c666758525@nixpkgs.nixlore.dev>
In-Reply-To: <94228@nixpkgs.nixlore.dev>
References: <94228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94228#issuecomment-666758525
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the Glibc-based stdenv from `nix-shell -p` is interfering with musl here. For instance, this works:

```
nix-shell -p musl --run 'echo "int main(void) { return 0; }" | NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu= musl-gcc -xc - && ./a.out'
```

The new Nix shell command in unstable nix doesn't automatically pull in stdenv:

```
nix shell nixpkgs#gcc nixpkgs#musl.dev -c sh -c 'echo "int main(void) { return 0; }" | musl-gcc -static -xc - && ./a.out'
```
