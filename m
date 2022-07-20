From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: All pods crashing with latest version
Date: Wed, 20 Jul 2022 02:06:58 +0000
Message-ID: <181790.c1189725218@nixpkgs.nixlore.dev>
In-Reply-To: <181790@nixpkgs.nixlore.dev>
References: <181790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181790#issuecomment-1189725218
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would you consider some improvement to the k3s testing to avoid this from happening again?
> > Somehow we should be checking for this situation of the cluster not working properly.
> 
> Yup, absolutely, we should have tests that would catch this.
> 
> I keep meaning to write a reasonable multi-node test, but keep not finding the time... If anyone wants to write one, I'd be happy to review, and if not, I'll probably eventually get to it sweat_smile
> 
> For this one, I think any test that ran "long enough" would work, since I think the single-node test we have didn't catch it just because it ran so quickly, before the kubelet got the chance to poll and decide to recreate the pod.

We could use the best solution to any race condition, sleep!

Seriously now, we can:

- Setup and start k3s
- Wait X minutes and poll base components status
- Deploy some pods to check if we can schedule and check its stats too
- Check DNS/Network trying to speak to these pods and maybe API Server too
