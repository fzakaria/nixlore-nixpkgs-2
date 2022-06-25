From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improving NixOS support of flake
Date: Sat, 25 Jun 2022 11:15:12 +0000
Message-ID: <178837.c1166259919@nixpkgs.nixlore.dev>
In-Reply-To: <178837@nixpkgs.nixlore.dev>
References: <178837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178837#issuecomment-1166259919
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 3. `nixosSystem` does not provide a default `system.configurationRevision` attribute, although `configurationRevision` is built-in (to `nixos-version`).
> 
> This may not always be desirable, as it creates generations where the only change is the revision, creating more generations and more deployment operations than necessary.

My understanding of this case is when the repository changes while the specific output is not affected. Are there other cases that I am missing? Thanks.

How about adding a function `nixosSystem'` that is the same as `nixosSystem` but with a default `system.configurationRevision`?
