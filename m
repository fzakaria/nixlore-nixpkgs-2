From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Fri, 04 Feb 2022 00:14:14 +0000
Message-ID: <157626.c1029520702@nixpkgs.nixlore.dev>
In-Reply-To: <157626@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#issuecomment-1029520702
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's strange. Do other `buildDotnetModule` derivations work? And could you show me the `CommandLine.runtimeconfig.json`? I unfortunately do not have a darwin machine to test this on.

You can also try setting the runtime ID with `-r osx-x64` in `dotnetFlags`, although that may require you to refetch the nuget deps with that runtime ID as well since It fetches some platform specific dependencies sometimes. It should control what platform you publish a native application for, which would be the executable we wrap to `$out/bin`. Normally it implicitly picks the host platform, but that behaviour is a bit dodgy sometimes. When this is unset, only a cross platform dll is produced which looks to be the case here.

As a workaround you could also wrap `dotnet $out/lib/formula-dotnet/CommandLine.dll` to `$out/bin` of course, I think that's our best option if nothing else works out.
