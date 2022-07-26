From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add option to make a self-contained build
Date: Tue, 26 Jul 2022 09:01:13 +0000
Message-ID: <182273.rc929709745@nixpkgs.nixlore.dev>
In-Reply-To: <182273.rc929696453@nixpkgs.nixlore.dev>
References: <182273@nixpkgs.nixlore.dev> <182273.rc929696453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182273#discussion_r929709745
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
> @@ -15,7 +21,7 @@ dotnetInstallHook() {
>                  --output "$out/lib/${pname}" \
>                  --configuration "@buildType@" \
>                  --no-build \
> -                --no-self-contained \

By default, `dotnet` builds a framework-dependant application, unless specified in project source (`.csproj`) or on command-line as we had before.

But we have the build (`dotnet build`) and install (`dotnet publish`) stages split up. If we build an application as framework-dependant (`--no-self-contained`, or no flag), then we also have to publish it with the same flag, and same for self-contained apps. If we mix up the flags in build and publish, we result in a runtime error.

The fact we didn't have the same flags passed to both dotnet build and dotnet publish was an error, that didn't really surface since we were only building framework-dependant apps, which is the default.

I guess this PR will also need a documentation update, and a note to not use self-contained builds for nixpkgs packages (which should probably be always framework-dependant).
