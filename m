From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Thu, 03 Aug 2023 18:53:22 +0000
Message-ID: <235041.c1664472975@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#issuecomment-1664472975
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I can't reproduce problem with omnisharp on my machine, @TomaSajt. However, I agree with you, that using `which dotnet` for finding out path to an actual binary/package location is not reliable. I oftentimes need to locate some binary when debugging nixpkgs stuff, and, by Sandro's advice, I use `realpath` for that - `$(realpath $(which $1))`. I even wrapped it into a small shell script as I use it constantly. So, in case of a dotnet it seems that we need to use the same approach, to reliably get a path to the /nix/store folder where dotnet sdk is actually located.
