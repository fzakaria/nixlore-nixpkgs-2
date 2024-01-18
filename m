From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Thu, 18 Jan 2024 14:33:48 +0000
Message-ID: <179136.c1898595424@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-1898595424
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't need to run `nuget-to-nix` manually, but if you do you need to pass in the dir you've restored the packages to, which is hopefully not the CWD. For example: `dotnet restore --packages=packageDir proj.csproj && nuget-to-nix packageDir >deps.nix; rm -r packageDir`
