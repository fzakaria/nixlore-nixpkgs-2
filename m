From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZERO Hydra Failures 20.09
Date: Tue, 08 Sep 2020 22:19:41 +0000
Message-ID: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE after initial 20.09 Release:
Fixing broken packages will always be possible throughout the lifetime of the 20.09 release. However, you may need to remove the broken = true; attr on the package. Otherwise please follow normal back-port conventions. :)

Old Post:
**Jobsets**: 
* https://hydra.nixos.org/jobset/nixos/release-20.09
* https://hydra.nixos.org/jobset/nixos/release-20.09-aarch64
* https://hydra.nixos.org/jobset/nixos/release-20.09-small
* https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-20.09-darwin
* https://hydra.nixos.org/jobset/nixpkgs/staging-20.09

## Mission
Every time we branch off a release we stabilize the release branch.
Our goal here is to get as little as possible jobs failing on the release-20.09 jobsets.
I'd like to heighten, while it's great to focus on zero as our goal, it's essentially to 
have all deliverables that worked in the previous release work here also.

## How many failing jobs are there?
At the opening of this issue we have the main `x86_64-linux` jobset at [**1153**](https://hydra.nixos.org/eval/1611945) failing jobs, `x86_64-darwin` at [**>7130**](https://hydra.nixos.org/eval/1611948), and `aarch64-linux` at [**7573+**](https://hydra.nixos.org/eval/1612013#tabs-still-fail).

### Previous releases first evals
[19.09](https://hydra.nixos.org/eval/1541512) had **1654** failing jobs.
[20.03](https://hydra.nixos.org/eval/1570712) had **1204** failing jobs,
[20.09](https://hydra.nixos.org/eval/1570712) had **1153** failing jobs,
So we're actually getting better at maintaining a more stable "unstable" channel.

However, our darwin story isn't as good (we need more darwin reviewers/contributors)
[20.03](https://hydra.nixos.org/eval/1571024) had **1384** failing jobs,
[20.09](https://hydra.nixos.org/eval/1611948) had **>7130** failing jobs,

## How to help (textual)
1. Select an evaluation of the [release-20.09 jobset](https://hydra.nixos.org/jobset/nixos/release-20.09) by #id
![Screenshot from 2020-02-08 15 20 41](https://user-images.githubusercontent.com/28888242/74192260-31207b00-4c23-11ea-8540-09fd77fb66fb.png)

2.  Find a failed job ❌️ 
![Screenshot from 2020-02-08 15 26 47](https://user-images.githubusercontent.com/28888242/74192277-3978b600-4c23-11ea-9f35-19a3988dd502.png)

3. Troubleshoot why it's failing and fix it

4. Create a Pull Request with the fix targeting master, wait for it to be merged. 
Generally the job fails on master also, you can verify that on Hydra - example URL: https://hydra.nixos.org/job/nixpkgs/trunk/bash.x86_64-linux.
That means most PR's should be target the `master` branch, however, if your PR causes around 500+ rebuilds, it's preferred to target `staging` to avoid compute and storage churn.

Always reference this issue in the body of your PR:
```
ZHF: #97479
```

5. After the master PR was merged, select the commit(s) from the master branch and cherry-pick the commit(s) into a backport PR. See [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes) for exact details on how that should be performed. An example can be found here: [Master PR](https://github.com/NixOS/nixpkgs/pull/97432) and [20.09 PR](https://github.com/NixOS/nixpkgs/pull/97459)

Please ping @NixOS/nixos-release-managers on the PR.
If you're unable to because you're not a member of the NixOS org please ping
@jonringer and @worldofpeace (the same people in the team).

## How to help video tutorial
@jonringer has made a video on YouTube to guide anyone through how fixing something for ZHF will look like: https://www.youtube.com/watch?v=4Zb3GpIc6vk&

## New to nixpkgs?
@jonringer created some videos to help get people started with nixpkgs:
- [Packaging a basic C application](https://www.youtube.com/watch?v=LiEqN8r-BRw)
- [Python nix packaging](https://www.youtube.com/watch?v=jXd-hkP4xnU)
- [Adding a package to nixpkgs](https://www.youtube.com/watch?v=fvj8H5yUKu8)
- [Backporting changes (ZHF)](https://www.youtube.com/watch?v=4Zb3GpIc6vk)

Also be sure to check out other resources at: https://github.com/nix-community/awesome-nix

## Packages that don't get fixed
The remaining packages will be marked as broken before the release (on the failing platforms).
You can do this like:
```nix
meta = {
  # ref to issue/explanation
  # `true` is for everything
  broken = stdenv.isDarwin 
};
```

[These are the utility flags used to test the type of platform](https://github.com/nixos/nixpkgs/blob/5d4821141bde599d6e40c14049b0d23bfc367b57/pkgs/stdenv/generic/default.nix#L135
).

## Closing
This is a great way to help NixOS, and it was some of my earliest contributions.
Let's go ✌️

 ✨️ @worldofpeace and @jonringer

cc @NixOS/nixpkgs-committers @NixOS/nixpkgs-maintainers

## Related Issues
- Timeline: #95535
- Feature Freeze Items: #95475 
- Release Notes: #95765

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97479
