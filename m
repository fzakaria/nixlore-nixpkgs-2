From: "l3m" <l3m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: naming issues: dotnet-sdk dotnet-runtime dotnet-aspnetcore
Date: Wed, 29 Nov 2023 07:53:03 +0000
Message-ID: <260915.c1831385042@nixpkgs.nixlore.dev>
In-Reply-To: <260915@nixpkgs.nixlore.dev>
References: <260915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260915#issuecomment-1831385042
X-GitHub-Login: l3m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So guess we can add the `-lts` and `-sts` aliases without much trouble - is everybody ok with that?

The -sts suffix is surprising. Because of how the dotnet release schedule works, it is only ever useful every other year. As new major versions are released at the end of the year, I will count them for the following year in this table. 

| Year | Latest | LTS | STS |  
| :----:|:------:|:---:|:----:|
| 2021 | 5.0 | 3.1 | 5.0 | 
| 2022 | 6.0 | 6.0 | not meaningful |
| 2023 | 7.0 | 6.0 | 7.0 |
| 2024 | 8.0 | 8.0 | not meaningful |

Not meaningful meaning that in those years, the last non-LTS version is out of support and generally everyone is advised to use the current LTS, not an outdated, out-of-support version. 

Therefore, while -lts makes sense, I think it's better to either have no suffix for the latest dotnet version (as it might be LTS or not, depending on the year), or use -current, -latest or something like that. 

I feel it doesn't make a lot of sense to have a -sts package, as what would it update to in the years where the latest version is an LTS? Having it point to the LTS seems surprising, but not updating to the latest version when a new version is released also seems suboptimal behavior.
