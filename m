From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.audiofile failes to compile
Date: Sun, 10 Jan 2021 21:21:02 +0000
Message-ID: <103215.c757545997@nixpkgs.nixlore.dev>
In-Reply-To: <103215@nixpkgs.nixlore.dev>
References: <103215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103215#issuecomment-757545997
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad - even though protobuf includes cmake files, the build actually seems to be based on automake(?).

However I attempted a similar patch using sed, but the protobuf *.la files don't appear to exist yet by the preBuild hook.

```
protobuf = super.protobuf.overrideAttrs (old: {
  preBuild = ''
    sed -iE "s|\([ ']\)[^ ]+libstdc\+\+\.la\([ ']\)|\1\2|g" src/*.la
  '';
});
```
