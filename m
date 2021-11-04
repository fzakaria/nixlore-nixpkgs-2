From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZERO Hydra Failures 21.11
Date: Thu, 04 Nov 2021 16:23:47 +0000
Message-ID: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Mission
Every time we branch off a release we stabilize the release branch.
Our goal here is to get as little as possible jobs failing on the trunk/master jobsets.
I'd like to heighten, while it's great to focus on zero as our goal, it's essentially to
have all deliverables that worked in the previous release work here also.

Please note the changes included in [RFC 85](https://github.com/NixOS/rfcs/blob/master/rfcs/0085-nixos-release-stablization.md).

Most significantly, branch off will occur on 2021 Nov 19; prior to that date, ZHF will be conducted
on master; after that date, ZHF will be conducted on the release channel using a backport
workflow similar to previous ZHFs.

## Jobsets

[nixos:release-21.11 Jobset](https://hydra.nixos.org/jobset/nixos/release-21.11)
[nixpkgs:nixpkgs-21.11-darwin Jobset](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-21.11-darwin)

## How many failing jobs are there?
At the opening of this issue we have
- the main `x86_64-linux` jobset at [**653**](https://hydra.nixos.org/eval/1718945?filter=x86_64-linux&compare=1718890&full=#tabs-still-fail) failing jobs
- `x86_64-darwin` at [**1449**](https://hydra.nixos.org/eval/1718945?filter=x86_64-darwin&compare=1718890&full=#tabs-still-fail)
- `aarch64-linux` at [**782**](https://hydra.nixos.org/eval/1718945?filter=aarch64-linux&compare=1718890&full=#tabs-still-fail)

Thanks to [nix-review-tools](https://github.com/nix-community/nix-review-tools) we know which dependencies are causing the most jobs to fail in these individual jobsets:

- [nixos:trunk-combined](https://tomberek.info/eval_reports/1718946.html)
- [nixpkgs:trunk](https://tomberek.info/eval_reports/1718945.html)
- https://tomberek.info/eval_reports/1723307.html

### Previous releases first evals
[20.09](https://hydra.nixos.org/eval/1570712) had **1153** failing jobs
[21.05](https://hydra.nixos.org/eval/1668017) had **789** failing jobs

## How to help (textual)
1. Select an evaluation of the [trunk jobset](https://hydra.nixos.org/jobset/nixpkgs/trunk)
![Screenshot](https://user-images.githubusercontent.com/7673602/117478795-701baa00-af14-11eb-8a82-8a846b464cce.png)

2.  Find a failed job ❌️ , you can use the filter field to scope packages to your platform, or search for packages that are relevant to you.
![Screenshot from 2020-02-08 15 26 47](https://user-images.githubusercontent.com/28888242/74192277-3978b600-4c23-11ea-9f35-19a3988dd502.png)
Note: you can filter for architecture by filtering for it, eg: https://hydra.nixos.org/eval/1719540?filter=x86_64-linux&compare=1719463&full=#tabs-still-fail

3. Search to see if a PR is not already open for the package. It there is one, please help review it.

4. If there is no open PR, troubleshoot why it's failing and fix it.

5. Create a Pull Request with the fix targeting master, wait for it to be merged.
If your PR causes around 500+ rebuilds, it's preferred to target `staging` to avoid compute and storage churn.

6. (after 2021 Nov 19) Please follow [backporting steps](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes) and target the `release-21.11` branch if the original PR landed in `master` or `staging-21.11` if the PR landed in `staging`. Be sure to do `git cherry-pick -x <rev>` on the commits that landed in unstable. @jonringer created [a video covering the backport process](https://www.youtube.com/watch?v=4Zb3GpIc6vk&t=520s).

Always reference this issue in the body of your PR:
```
ZHF: #144627
```
Please ping @NixOS/nixos-release-managers on the PR.
If you're unable to because you're not a member of the NixOS org please ping @jonringer, @tomberek , @nrdxp

## How can I easily check packages that I maintain?
You're able to check failing packages that you maintain by running:
```
# from root of nixpkgs
nix-build maintainers/scripts/build.nix --argstr maintainer <name>
```
## New to nixpkgs?
- [Packaging a basic C application](https://www.youtube.com/watch?v=LiEqN8r-BRw)
- [Python nix packaging](https://www.youtube.com/watch?v=jXd-hkP4xnU)
- [Adding a package to nixpkgs](https://www.youtube.com/watch?v=fvj8H5yUKu8)
- other resources at: https://github.com/nix-community/awesome-nix
- https://nix.dev/tutorials/

## Packages that don't get fixed
The remaining packages will be marked as broken before the release (on the failing platforms).
You can do this like:
```nix
meta = {
  # ref to issue/explanation
  # `true` is for everything
  broken = stdenv.isDarwin; 
};
```
## Closing
This is a great way to help NixOS, and it is a great time for new contributors to start their nixpkgs adventure.  :partying_face:

cc @NixOS/nixpkgs-committers @NixOS/nixpkgs-maintainers @NixOS/release-engineers

## Related Issues
- Timeline: [Discourse: 21.11 Release Timeline](https://discourse.nixos.org/t/lets-have-a-great-21-11-release-cycle/15262)
- Feature Freeze Items: ##140168

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144627
