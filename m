From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fix darwin build of unar
Date: Wed, 10 Nov 2021 15:06:55 +0000
Message-ID: <145368.c965351450@nixpkgs.nixlore.dev>
In-Reply-To: <145368@nixpkgs.nixlore.dev>
References: <145368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145368#issuecomment-965351450
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone wants to know what is the link error I am getting, here is the build log: http://ix.io/3EBa

The error:

```
ld: file not found: /nix/store/q52ki50zqgjp75r4ng4q50aqbpdzc3ra-clang-7.1.0/lib/arc/libarclite_macosx.a
```

As far I understand from searching, `libarclite_macosx.a` is proprietary so we can't link to it directly. Still, I am really curious on why it is trying to build with ARC enabled since I am not passing `-fobjc-arc` as parameter to `xcodebuild`.
