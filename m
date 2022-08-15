From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 19:04:01 +0000
Message-ID: <182409.c1215619116@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1215619116
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so if you set DOTNET_ROOT to .net6 runtime, but add .net sdk 7 to your path, omnisharp can't find it?

Correct, it cannot because it uses DOTNET_ROOT to find the .NET SDK itself (and the .NET compiled binary uses it to find how to run the rest of the program).
A workaround is hardcoding the path to the .NET SDK in an `omnisharp.json` but that's less than ideal as in every rebuild of your system the hash would change making that `omnisharp.json` file obsolete.

Another point to making DOTNET_ROOT default to the SDK instead of the runtime is that the cases where you'd want to run only this program but not need the runtime would be very few and more of an exception than the norm imo.
