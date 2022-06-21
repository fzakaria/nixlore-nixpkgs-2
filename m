From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: FsAutoComplete
Date: Tue, 21 Jun 2022 01:16:56 +0000
Message-ID: <178386.c1161034376@nixpkgs.nixlore.dev>
In-Reply-To: <178386@nixpkgs.nixlore.dev>
References: <178386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178386#issuecomment-1161034376
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had an idea to put this to install Paket:

```nix
preConfigure = ''
  dotnet tool install --ignore-failed-sources --global --add-source ${dotnetPackages.Paket}/lib/dotnet/Paket Paket
'';
```

However this also fails at:

```
/build/wsg1k3sj.i2m/restore.csproj : warning NU1801: Unable to load the service index for source https://api.nuget.org/v3/index.json.
/build/wsg1k3sj.i2m/restore.csproj : error NU1101: Unable to find package paket. No packages exist with this id in source(s): /nix/store/vlfd6x385x3wzlg341vmlxmyk9x5i2cy-Paket-7.1.5/lib/dotnet/Paket, nuget.org
```
