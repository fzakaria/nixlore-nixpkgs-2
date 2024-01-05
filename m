From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Fri, 05 Jan 2024 23:21:05 +0000
Message-ID: <190129.c1879373538@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1879373538
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/dotnet I'm much happier with this now, so some feedback would be useful.

I went with `dotnet_8_0`, instead of adding to `dotnetCorePackages` as with previous iterations.  The idea was to have one object that represents a version of the sdk, associated runtimes, packages, artifacts.

I haven't tested this on anything other than linux-x64 so far.  I'd be very surprised if the other platforms work.  I can probably test arm on an emulator, but I'm not sure how I can test darwin.  If anyone wants to help out that would be cool.

One worrying problem is how we currently gather dependencies by restoring for all target RIDs.  The source-built sdk will only have packages for the target system.
