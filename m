From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: solution-level --output option no longer valid for build-related commands
Date: Fri, 26 May 2023 11:21:54 +0000
Message-ID: <220985.c1564242763@nixpkgs.nixlore.dev>
In-Reply-To: <220985@nixpkgs.nixlore.dev>
References: <220985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220985#issuecomment-1564242763
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this issue can be closed, since the `--output` deprecation was reverted in 7.0.201, and didn't come back in any other dotnet version. The warning is valid - you should pass `.csproj` files to `projectFiles` and I don't think we should add workarounds to avoid it.
In case dotnet decides to block the `--output` command, we can add your workaround then, and start work on fixing up packages that depend on solution building.

The `netcoredbg` you mentioned was unrelated and was fixed
