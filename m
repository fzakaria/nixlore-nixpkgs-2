From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: solution-level --output option no longer valid for build-related commands
Date: Mon, 13 Mar 2023 14:55:30 +0000
Message-ID: <220985.c1466304274@nixpkgs.nixlore.dev>
In-Reply-To: <220985@nixpkgs.nixlore.dev>
References: <220985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220985#issuecomment-1466304274
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested workaround worked for me, so I opened the draft. But running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` showed that it breaks some of the existing builds e.g. `BaGet`
```console
error: builder for '/nix/store/y6n0pkxc85idh69nshbqg873114vjng0-BaGet-0.4.0-preview2.drv' failed with exit code 1;
       last 10 log lines:
       > Finished dotnetBuildHook
       > installing
       > Executing dotnetInstallHook
       > Microsoft (R) Build Engine version 16.7.3+2f374e28e for .NET
       > Copyright (C) Microsoft Corporation. All rights reserved.
       >
       > MSBUILD : error MSB1001: Unknown switch.
       > Switch: --property:PublishDir=/nix/store/z28fbkppd3czh7wg60nkasgvbcikqmkx-BaGet-0.4.0-preview2/lib/BaGet
       >
       > For switch syntax, type "MSBuild -help"
```
