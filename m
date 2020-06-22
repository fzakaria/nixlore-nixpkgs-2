From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet core debugging
Date: Mon, 22 Jun 2020 04:54:45 +0000
Message-ID: <91179.c647275556@nixpkgs.nixlore.dev>
In-Reply-To: <91179@nixpkgs.nixlore.dev>
References: <91179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91179#issuecomment-647275556
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally this has to do with how dotnet publishes/builds outputs. It will usually dump some native libraries into a directory, but those shared libraries aren't able to reference the correct dependencies they need. 

In your shell, you could probably do something like:
```
lpath = lib.makeLibraryPath [ stdenv.cc.cc libunwind libuuid icu openssl zlib curl ];
export LD_LIBRARY_PATH=${lpath}
```
and it may solve your issue.


I just switched teams at work, and will be using dotnet again. I'll try to improve the usability of it then.
