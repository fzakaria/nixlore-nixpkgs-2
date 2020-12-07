From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions discussion
Date: Mon, 07 Dec 2020 01:57:13 +0000
Message-ID: <105783.c739617523@nixpkgs.nixlore.dev>
In-Reply-To: <105783@nixpkgs.nixlore.dev>
References: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-739617523
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Until yesterdays PR that fixed the outbreak I wasn't even aware of the PR or else I'd have commented earlier.
> 
> I pretty much like the prospect of having the ability to declare my firefox extensions and have them sync'ed between all my devices without requiring firefox sync (or similar impurities).
> 
> My feedback here is not to discourage the contributor frrom further changes but just reflects my thoughts on the whole issue.
> 
> While overall positive with the idea the change looks very intrusive and is probably a hack (copying the binaries around…) and should probably have receive proper review on the method used. The PR that introduced the breakage didn't remotely comply with our contribution guidelines (just look at the commits…). Which should be the lower end of the bar. I welcome the added documentation to the newly added options but that doesn't guarantee any kind of release quality.
> 
> Modifying the Firefox code (and to that extend the wrapper) always deals with _valuable state_ of the user. Regardless of the fact that this is on unstable or not we should take better precautions on these cases. The worst that can happen with a Firefox bump is most likely loosing the entire profile Thankfully we only lost plugins and their configuration with this change.
> 
> In the previous round of this change I commented with a request for tests ([#74297 (comment)](https://github.com/NixOS/nixpkgs/pull/74297#issuecomment-559240748)) as the wrapper script is gaining in complexity with these kinds of _hacks_ being applied. As the contributor stated that he didn't have the time back then and the PR went stale after a while I eventually forgot about the initiative. This time around I'd have appreciated a ping on the PR as the feedback would have probably been the same. We need to properly ensure we aren't screwing around with users data. The API surface of the wrapper script has laregly grown evolutionary and probably needs a make over. I am not asking this from the contributor of the latest change but _having been in the know_ about this change would have ensured more active feedback from those that have been caring about Firefox for >3y now.
> 
> So lets please take a learning from this and be more careful with merging. Having to wait months for changes to go in because of formalities might sound stupid and is tiresome but IMHO proper reviews and pinging the right maintainers should be warranted.
> 
> The tip of the iceberg is discussing making things a flake while flakes aren't even beta quality software or standardized at all... If we want to be taken seriously we should probably not do such ad-hoc decisions that are incompatible with most of the users?

Ah yes great idea asking for a testing harness. The only problem with it is that writing and maintaining it is hackier and more work then the Firefox wrapper implementation itself. Also I am intrigued of your definition of a _hack_, because copying executables and linking configuration into the right places is how NixOS works. Fact is, there is a reason nobody till now wrote a Firefox addon wrapper, because it's a _ton_ of work. Was there a slip up on my part and on part of the reviewers? Yes and I'm sorry for the inconvenience it brought to people on unstable, I did my utmost to quickly address the issue, it certainly won't happen again.
But also... it's always easy to point fingers from a safe distance and demanding a testing harness .
