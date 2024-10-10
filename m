From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: adding runtimeId to hooks for fsproj
Date: Thu, 10 Oct 2024 12:57:39 +0000
Message-ID: <248650.c2405018533@nixpkgs.nixlore.dev>
In-Reply-To: <248650@nixpkgs.nixlore.dev>
References: <248650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248650#issuecomment-2405018533
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs (https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-build) say:

> PROJECT | SOLUTION
>
> The project or solution file to build. If a project or solution file isn't specified, MSBuild searches the current working directory for a file that has a file extension that ends in either proj or sln and uses that file.

However it also does appear to accept a directory, which it will search in the same way it describes searching the current working directory.

If it's searching a directory and more than one of *.sln *.*proj exists, it'll fail.

So maybe in that case it would be simplest to just omit the runtime if it's either:

1. a path *.sln
2. a path to a directory containing *.sln

Building solutions is probably more of a special case anyway, and often needs to be avoided due to https://learn.microsoft.com/en-us/dotnet/core/compatibility/sdk/7.0/solution-level-output-no-longer-valid.
