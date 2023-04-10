From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add packaging README regarding release versioning
Date: Mon, 10 Apr 2023 10:22:47 +0000
Message-ID: <224483.rc1161612738@nixpkgs.nixlore.dev>
In-Reply-To: <224483.rc1159767951@nixpkgs.nixlore.dev>
References: <224483@nixpkgs.nixlore.dev> <224483.rc1159767951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224483#discussion_r1161612738
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -0,0 +1,73 @@
> [...]
> +
> +(Note: the above graph will render if you view this markdown on GitHub, or when using [mermaid](https://mermaid.js.org/))
> +
> +In this scenario even though k3s 1.24 is still technically supported when the NixOS 23.05
> +release is cut, since it goes EOL before the NixOS 23.11 release is made, we would
> +not want to include it. Similarly, k3s 1.25 would go EOL before NixOS 23.11.
> +
> +As such, we should only include k3s 1.26 in the 23.05 release.

I thought that's what I just did 😅. I guess I didn't explain myself finely... it'll be better with an example.

## A real-world example: dealing with Rancher

Let's say it's 2023-05-01. NixOS 23.05 is released. My servers are using NixOS 22.11 with k3s-v1.24.10+k3s1. I want to upgrade them.

Why am I using that K3s version instead of 1.25 or 1.26? Because I use Rancher 2.7.1 on that cluster. And, according to [Rancher's support matrix](https://www.suse.com/suse-rancher/support-matrix/all-supported-versions/rancher-v2-7-1/), the highest supported k3s version by Rancher 2.7.1 is 1.24:

![image](https://user-images.githubusercontent.com/973709/230876292-80148c7c-45c8-447b-bc16-b23287da07c4.png)

Also because 1.24 is [still a supported k8s and k3s release until 2023-07-28](https://endoflife.date/kubernetes). So, everything is supported if I stay on 1.24. If I update to 1.25, Rancher is not supported.  Thus, I stay on 1.24.

When will Rancher support 1.25? According to https://github.com/rancher/rancher/issues/38701, quite soon in the 2.7.2 release. But I still don't know when that'll be released.

What am I to expect from NixOS? Well, I expect it still has K3s 1.24 releases available, because that's still supported upstream. Let's say NixOS is nice to me and does that. I upgrade my servers to NixOS 23.05 but keep K3s running on the 1.24 derivation.

Time goes by, a couple of weeks pass, and we're at 2023-05-15. It turns out Rancher 2.7.2 got released. It supports k3s 1.25. Cool! Let's upgrade. I install Rancher through the helm chart, so it has nothing to do with NixOS. Let's say I do that and it upgrades without problems.

Ok, time to upgrade my cluster! How? Following https://github.com/NixOS/nixpkgs/issues/213943#issue-1565759962. As explained above, step number 1 is to _upgrade the cluster to the latest patch release of the minor release I'm currently using_. Which one is it? [k3s v1.24.12+k3s1 is already available](https://github.com/k3s-io/k3s/releases/tag/v1.24.12%2Bk3s1) (although in this future scenario, it could be something even newer).

Since I maintain K3s and just noticed it's some versions behind upstream, I open a PR to nixpkgs, we merge that, I update my servers, and get the latest patch release for 1.24 (which BTW includes CVE fixes). The task is done: I'm on the latest K3s 1.4.x release. 🏆

Now I must update to K3s 1.25.x on the most updated patch version. Let's take a look. Currently, on NixOS that's 1.25.3+k3s1; but [upstream is on  v1.25.8+k3s1 already](https://github.com/k3s-io/k3s/releases/tag/v1.25.8%2Bk3s1). Just like before, I update it on nixpkgs before proceeding to the next step.

The next step is a bit more delicate. I have to upgrade my cluster to 1.25 by order (servers first, one by one; then workers in no particular order). K3s 1.25.8 is already on nixpkgs, so I upgrade my servers doing that process. Cool! , finished!

Now, should I take this chance to update to 1.26? Well, I'll have to start over again:
1. Make sure Rancher supports k3s 1.26
2. If so, make sure NixOS is on the latest k3s 1.25.x and 1.26.x releases (This time I have more chances to get a "yes" because there's an automated update script).
3. When that's done, Do the update.

## How does the example matter to NixOS?

The example shows that upgrading K3s for production is complex and delicate. It also shows that a sysadmin can still need to stick to lower-but-still-supported releases for a while because of good reasons.

If nixpkgs drops support for K3s < 1.26 while upstream still supports them, then the *required step* of upgrading to the newest patch release of the minor release you're currently running *can't be done* (with official packages).

NixOS users should be able to predict k3s support based on the upstream calendar, because the other in-cluster tools that they are using use that calendar, not NixOS'.

## My proposal

So IMHO, to make NixOS the best OS for running k3s, it should:
- Provide one K3s package per minor version supported upstream at the date of the launch of NixOS.
- Automated update scripts for all those minor versions, so our dear update bot makes sure they always match the latest patch version from upstream. This is done already for 1.26, so we can stick with manual updates for prior versions and just care for this on >= 1.26 if you want.
- Once upstream drops support of a minor version, NixOS does too. But not before.
