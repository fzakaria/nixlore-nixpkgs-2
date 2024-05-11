From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 16:38:02 +0000
Message-ID: <143820.c2105949458@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-2105949458
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Quick remark though, in the absence of a better protocol that would require adoption across build systems to be useful for the build farm, it seems like to me that having this is a stopgap solution for the current waste at the nixpkgs scale.
>
> I generally concur. I think this should be possible to delete in the future in its current design without worrying about older nixpkgs versions (that is, it does _not_ introduce interfaces we promise to exist) and I don't think that this design is too problematic to ship. Already, shipping it would fix operational problems of make build systems, and I think the ways it could fail would at least be somewhat obvious (if something breaks, you cause a deadlock).
>
> I think someone, probably you, mentioned somewhere having Prometheus monitoring of the jobserver. I would like this but it should probably be in a separate PR for review reasons, and that would be relatively harmless since it's not in stdenv itself. Adding this would reduce my concerns about potential operational problems as we would be able to find if a worker is leaking tokens, even if that doesn't feel likely to be very possible. Or also if we could observe a 10000 long buffer of who things got assigned to in relation to time (and generate a statemap, if i have my terms not mixed up) that we could pull via metrics api to see how much the unfairness is a problem in practice.

Awesome, thank you for the thorough review <3. Will do that.
