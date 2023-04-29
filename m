From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosie: unstable-2020-01-11 -> 1.3.0
Date: Sat, 29 Apr 2023 20:35:42 +0000
Message-ID: <228953.c1528867232@nixpkgs.nixlore.dev>
In-Reply-To: <228953@nixpkgs.nixlore.dev>
References: <228953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228953#issuecomment-1528867232
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs patches on darwin:

```nix
  preInstall = lib.optionalString stdenv.isDarwin ''
    install_name_tool -add_rpath $out/lib build/bin/rosie
    install_name_tool -id $out/lib/librosie.dylib build/lib/librosie.dylib
  '';
```
