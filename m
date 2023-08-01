From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: {28,29.1-rc1} -> 29.1
Date: Tue, 01 Aug 2023 02:20:32 +0000
Message-ID: <246203.c1659463938@nixpkgs.nixlore.dev>
In-Reply-To: <246203@nixpkgs.nixlore.dev>
References: <246203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246203#issuecomment-1659463938
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About the news, --with-native-compilation now accepts the option =aot.

I looked into that but we don't need to change anything as we use the env var `NATIVE_FULL_AOT` that achieves the same thing and I didn't want to break up the grouping of:
```nix
  env = {
    NATIVE_FULL_AOT = "1";
    LIBRARY_PATH = lib.concatStringsSep ":" libGccJitLibraryPaths;
  };
```
as I think it makes it more clear why we're setting the library path.
