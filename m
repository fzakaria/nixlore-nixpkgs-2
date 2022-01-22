From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shogun derivation installs wrong CMake files (i.e. which point to inexistent /nix/store/path)
Date: Sat, 22 Jan 2022 21:12:57 +0000
Message-ID: <156098.c1019359044@nixpkgs.nixlore.dev>
In-Reply-To: <156098@nixpkgs.nixlore.dev>
References: <156098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156098#issuecomment-1019359044
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the issue with shogun. When installing the configuration files, CMake calculates the prefix to the installed library based on the `$dev` output directory, instead of the default `$out`, and I missed it when I split the derivation into multiple outputs. I wonder why it's not a more widespread issue, only a few derivations patch it.

But that `feat` derivation still doesn't build:

```
feat> /tmp/nix-build-feat-0.4.2.drv-0/source/src/pop/op/learn/n_split.cc:216:30: error: no viable overloaded '='
feat>             class_weights(c) = float(
feat>             ~~~~~~~~~~~~~~~~ ^ ~~~~~~
```

This is in macOS, though. Maybe it works on Linux.
