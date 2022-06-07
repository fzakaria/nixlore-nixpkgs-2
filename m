From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome settings should have a schema_version
Date: Tue, 07 Jun 2022 11:16:52 +0000
Message-ID: <173938.c1148529568@nixpkgs.nixlore.dev>
In-Reply-To: <173938@nixpkgs.nixlore.dev>
References: <173938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173938#issuecomment-1148529568
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse That would work, but it would require manual maintenance to keep that in sync - which in turn requires either inspection of the source code, or creating a config and extracting that value.

This is what I meant with
> Explicitly checking and maintaining the schema_version default (to keep it at the newest one) might be too much of a maintenance burden.

Maybe there is a way to solve this in an automated fashion - that would be the best case.

At this point, I'd also assume that some people use the module in its current state - implicitly using a `schema_version` 0. Defaulting to that and/or adding an error/warning would keep these configs working without much intervention. Maybe I'm a bit too anxious to break old configs at this point.
