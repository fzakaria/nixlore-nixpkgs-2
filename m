From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Fri, 12 Aug 2022 18:15:23 +0000
Message-ID: <185327.c1213385351@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#issuecomment-1213385351
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for taking the time to include this fix in `buildDotnetModule`, fixing this for future packages definitely seems like the best move.

Seeing how it breaks/doesn't do anything for packages that do not include a `dotnet tool`, I think it would be best to guard it behind a flag, something like `restoreDotnetTool` perhaps? I think it makes the most sense for it to be disabled by default, since (as far as i know) it's not extremely common for packages to use `dotnet tool` functionality.

Also, looking at the commit in this PR making the addition to `buildDotnetModule` also includes lockfile regeneration of unrelated packages, I think those should be done in a seperate commit (if they're required at all).
