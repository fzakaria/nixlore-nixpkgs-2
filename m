From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc 2.6.6 doesn't build on darwin
Date: Wed, 16 Nov 2022 13:50:15 +0000
Message-ID: <172165.c1317054457@nixpkgs.nixlore.dev>
In-Reply-To: <172165@nixpkgs.nixlore.dev>
References: <172165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172165#issuecomment-1317054457
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor I came across this issue because I was investigating something else, this is because of the wrap qt apps hook which wraps all the executable files, even if it's a dynamic library. This can be fixed by removing the executable flag from the library.

You might be able to resolve it with something like:

```
preFixup = ''
  chmod -x $out/Applications/KeePassXC.app/Contents/PlugIns/*.so
''
```

In the derivation. This should be fixed in the fixup script however
