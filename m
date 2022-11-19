From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils-unwrapped-all-targets does not include `as` on aarch64-darwin
Date: Sat, 19 Nov 2022 08:43:01 +0000
Message-ID: <201753.c1320836209@nixpkgs.nixlore.dev>
In-Reply-To: <201753@nixpkgs.nixlore.dev>
References: <201753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201753#issuecomment-1320836209
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `staging-next`'s build log: https://hydra.nixos.org/log/p1691fwmmb3qb03k75gvdm7lbakzhk57-binutils-2.39.drv `gas`, `gprof` and `ld` were indeed skipped when built:

```
*** This configuration is not supported in the following subdirectories:
     zlib ld gas gprof
    (Any other directories should still work fine.)
```

It's explicitly filtered out in a top-level configure:

```
# configure.ac
case "${target}" in
  ...
  aarch64-*-darwin*)
    noconfigdirs="$noconfigdirs ld gas gdb gprof"
    noconfigdirs="$noconfigdirs sim target-rda"
```

I suggest filing an upstream bug to check if it's a feature. There are probably some limitations building it as the default target will be unselectable and thus would have to be named anything but `gas`.
