From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixOS release criterias
Date: Thu, 01 Oct 2020 23:12:40 +0000
Message-ID: <99334.c702443534@nixpkgs.nixlore.dev>
In-Reply-To: <99334@nixpkgs.nixlore.dev>
References: <99334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99334#issuecomment-702443534
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, it definitely feels like "what could be an issue" when trying to think of when we can release. Having a set criteria would go a long way for the community to align toward similar goals. For ZHF, just saying "hey, look at failing hydra jobs, we'll try to get as many as we can" isn't the most focused stabilization effort; also there's no prioritization of efforts. Are you fixing a package that no one uses, or are you fixing something that affects a lot of users? We don't know.

Maybe we should introduce some package tiers. So we prioritize packages to fix. An interesting metric to determine this might be how many maintainers there for a given package. If you want to see a package maintained, then you should add yourself as a maintainer. Maybe also expand the "maintainer teams" concept to include a "core" team, so that some critical packages which are kind of "owned" by the community still have representation in this model.

Some "difficulties" I've had so far (These are semi-off topic, but impacted the ability review PRs or gain momentum for ZHF):
- Trying to cram major breaking changes right before or during branch off is also... frustrating.
  -  The LUKS issue was a major contributor to delaying ZHF
  -  The Qt bump now resulted in master and release being quite divergent. Not to mention it silently broken hydra eval for ~36 hrs https://github.com/NixOS/nixpkgs/pull/99139
- Staging-next doesn't have a nixos tests hydra jobset, there were some regressions, which "slipped through" and they should serve for the criteria for when `staging-next` is "stable-enough"
- Ofborg now takes around 4-12 hrs to completely eval a PR, darwin builds can take more than a few days (generally worthless at this point).
