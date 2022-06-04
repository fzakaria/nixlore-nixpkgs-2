From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: mark dotnet unbroken on Darwin
Date: Sat, 04 Jun 2022 01:27:26 +0000
Message-ID: <176000.c1146489347@nixpkgs.nixlore.dev>
In-Reply-To: <176000@nixpkgs.nixlore.dev>
References: <176000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176000#issuecomment-1146489347
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the build on Darwin doesn’t get work with sandboxing enabled.

```
error	21:25:57.744529-0400	kernel	Sandbox: dotnet(3933) deny(1) file-read-metadata /usr/share/icu/icudt70l.dat
```

Adding the following allows it to build. Not sure if there is a better way short of building .NET from source.

```
sandboxProfile = ''(allow file-read* (literal "/usr/share/icu/icudt70l.dat"))'';
```
