From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision of dotnet-sdk and dotnet-runtime
Date: Fri, 04 Nov 2022 06:06:22 +0000
Message-ID: <199413.c1303016640@nixpkgs.nixlore.dev>
In-Reply-To: <199413@nixpkgs.nixlore.dev>
References: <199413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199413#issuecomment-1303016640
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is because you should not install more than one dotnet package using the normal means.

In your case, you should just install dotnet-sdk, since it already includes dotnet-runtime (which you can see by running dotnet --info).

If you want to install more than one dotnet version, you can use the dotnetCorePackages.combinePackages function, which will generate a combined package avoiding collisions.
