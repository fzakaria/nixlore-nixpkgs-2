From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: add darwin support
Date: Sun, 14 Nov 2021 07:06:13 +0000
Message-ID: <141413.c968219244@nixpkgs.nixlore.dev>
In-Reply-To: <141413@nixpkgs.nixlore.dev>
References: <141413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141413#issuecomment-968219244
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on darwin, `otool -L ./result/Applications/BCompare.app/Contents/MacOS/BCompare` gives this 

```
...
	/usr/lib/libbz2.1.0.dylib (compatibility version 1.0.0, current version 1.0.5)
	/usr/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libobjc.A.dylib (compatibility version 1.0.0, current version 228.0.0)
	/usr/lib/libiconv.2.dylib (compatibility version 7.0.0, current version 7.0.0)
	/usr/lib/libz.1.dylib (compatibility version 1.0.0, current version 1.2.11)
```
Are these libs allowed to be impure or should we fix it with `install_tool_helper`?
