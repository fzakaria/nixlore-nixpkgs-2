From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] ryujinx: 1.1.100 -> 1.1.181
Date: Mon, 18 Jul 2022 00:40:23 +0000
Message-ID: <181887.c1186646325@nixpkgs.nixlore.dev>
In-Reply-To: <181887@nixpkgs.nixlore.dev>
References: <181887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181887#issuecomment-1186646325
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, build failed. Maybe I should regenerate the `deps.nix` from scratch, on 22.05? I just copied it from the original commit when the conflicts arose, so it's the exact same file as master.

All the errors look like this:
```
/build/source/Ryujinx.Audio.Backends.SoundIo/Ryujinx.Audio.Backends.SoundIo.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.win-x64 with version (= 6.0.5) [/build/source/Ryujinx.sln]
/build/source/Ryujinx.Audio.Backends.SoundIo/Ryujinx.Audio.Backends.SoundIo.csproj : error NU1102:   - Found 1 version(s) in /nix/store/nbzw894s5qmmwb1zwvkv1gmaxjq1fq00-ryujinx-1.1.181-nuget-source/lib [ Nearest version: 6.0.6 ] [/build/source/Ryujinx.sln]
```

I'm thinking it's a version mismatch between master and 22.05 (.5 vs .6 on master), so regenerating the deps file should work fine.

Maybe we should just bump 22.05 to .NET 6.0.6?
