From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Thu, 28 Jul 2022 22:25:59 +0000
Message-ID: <182409.c1198689396@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1198689396
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, on further investigation, the binary *wasn't* being patched and .NET 7 support is still broken.

.NET 6 (and lower) don't use the interpreter nor rpath from the dotnet binary
.NET 7 does (which is why `dotnet run` works on it)

we'll probably need to change how `buildDotnetModule` and co. work.
