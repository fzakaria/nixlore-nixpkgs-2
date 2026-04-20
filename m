From: "manueljacob" <manueljacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Mon, 20 Apr 2026 16:14:41 +0000
Message-ID: <221419.c4282460321@nixpkgs.nixlore.dev>
In-Reply-To: <221419@nixpkgs.nixlore.dev>
References: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419#issuecomment-4282460321
X-GitHub-Login: manueljacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Filed https://sourceware.org/PR30245 for `binutils-gdb` upstream.

I have commented on the upstream bug report. This seems to already have been fixed in upstream binutils.

I tried the above derivations. The output of the Go derivation contains date `Thu Jan  1 00:00:00 1970` and the output of the C derivation contains date `Tue Jan  1 00:00:00 1980` (regardless of the value of `dontStrip`).

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11-arch1-1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ykmccwh1wizbdg331djsyv0imp6z0r1x-nixpkgs/nixpkgs`
```

It seems like this issue can be closed. If you run into any other reproducibility problems caused by binutils, feel free to CC me here or in the Sourceware Bugzilla.
