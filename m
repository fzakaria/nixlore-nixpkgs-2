From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] promexplorer: init at 0.0.3
Date: Tue, 11 Apr 2023 19:19:17 +0000
Message-ID: <224854.c1503970139@nixpkgs.nixlore.dev>
In-Reply-To: <224854@nixpkgs.nixlore.dev>
References: <224854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224854#issuecomment-1503970139
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `Security` dependency comes from nim's standard library rng, and so any nim app that uses the rng currently needs it explicitly declared. Because of this, most nim apps in nixpkgs are currently broken on darwin.
> 
> It seems like how this would work ideally is that the nim standard library should have `propagatedBuildInputs = optional isDarwin Security`, but I haven't figured out a good way to do this, because the standard library is bundled with the `nim` derivation. `nim` is always a `nativeBuildInput`, and so it's propagated inputs don't get passed through.

Yeah, I saw that discussion, that's why I was speculating if it could be handled more nicely in buildNimPackage. Anyways, for this package until we have a general fix, @sikmir 's suggested fix should be fine, right?
