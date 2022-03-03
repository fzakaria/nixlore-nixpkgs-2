From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetPackage: xbuild tool is deprecated and will be removed in future updates, use msbuild instead
Date: Thu, 03 Mar 2022 08:48:40 +0000
Message-ID: <162387.c1057812024@nixpkgs.nixlore.dev>
In-Reply-To: <162387@nixpkgs.nixlore.dev>
References: <162387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162387#issuecomment-1057812024
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the record, i gave up at

```
NETSDK1064: Package UTF.Unknown, version 2.5.0 was not found
```

i add the library with

```sh
        ln -s -v ${UTF.Unknown}/lib/dotnet/UTF.Unknown $d/packages/UTF.Unknown.${UTF.Unknown.version}
```

but its not found by msbuild.
i tried to debug with `msbuild -verbosity:diagnostic` and `strace -ff msbuild`, but no help

https://github.com/milahu/nur-packages/tree/master/pkgs/subtitleedit
