From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Tue, 11 Oct 2022 09:28:41 +0000
Message-ID: <185327.c1274399504@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#issuecomment-1274399504
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ivv,

I had an initial implementation with a guarding flag, but I figured out that 1) it seems to work for all packages even if there is no tools to restore, and no tools-config-file-thing and 2) the overhead is pretty small anyway.

Given the small number of dotnet modules, I decided to take the time to update them all. Now there is no flag to discover for packagers, so that's less complexity at a small cost.

You mention that it breaks packages. Can you give me an example ? You also say that it updates the lockfile. Do you also have an example ? Some packages have seen their dependencies updated in this PR. I was under the impression that it was because of previous version bumps where the fetcher script was not run. Maybe I am wrong.
