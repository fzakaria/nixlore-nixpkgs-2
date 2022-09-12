From: "cameron-martin" <cameron-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv's linuxHeaders (or allowedRequisites) incorrect in the presence of overlays overriding glibc
Date: Mon, 12 Sep 2022 11:24:15 +0000
Message-ID: <174236.c1243597686@nixpkgs.nixlore.dev>
In-Reply-To: <174236@nixpkgs.nixlore.dev>
References: <174236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174236#issuecomment-1243597686
X-GitHub-Login: cameron-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `linuxHeaders = glibc.linuxHeaders;` instead of `linuxHeaders = builtins.head glibc.buildInputs;`. However, when I try this I get the following error:

```
error: assertion '(libc_bin == (bintools).libc_bin)' failed

       at /nix/store/wdf2jhfwsn294yk4n91fhz660bi9l0np-source/pkgs/build-support/cc-wrapper/default.nix:119:1:

          118| # Ensure bintools matches
          119| assert libc_bin == bintools.libc_bin;
             | ^
          120| assert libc_dev == bintools.libc_dev;
(use '--show-trace' to show detailed location information)
```

Do you know how to make these versions match?
