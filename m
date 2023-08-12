From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dotnet check hook fails with "The argument $pathToDll is invalid"
Date: Sat, 12 Aug 2023 06:14:30 +0000
Message-ID: <248553.c1675733360@nixpkgs.nixlore.dev>
In-Reply-To: <248553@nixpkgs.nixlore.dev>
References: <248553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248553#issuecomment-1675733360
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dotnet test` needed `runtimeId` argument. Without the argument it was looking for assembly at wrong path 
`/build/rr9zx76lihliambph0zdd2k779iyin87-source/console-app-tests/bin/Release/net7.0/console-app-tests.dll ` when assembly was at `/build/rr9zx76lihliambph0zdd2k779iyin87-source/console-app-tests/bin/Release/net7.0/linux-x64/console-app-tests.dll`

I had to change both how the `testProjectFile` defined in the repro to include full project file path with extension and modify the `dotnet-check-hook.sh`

This builds fine `nix build "github:anpin/dotnet-check-repro?ref=fix"`
