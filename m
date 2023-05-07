From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Sun, 07 May 2023 23:25:25 +0000
Message-ID: <218020.c1537566252@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#issuecomment-1537566252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should look into why your browser isn't caching those static assets.
> Because mine does. You might have to fix your nginx config or whatever you are using.

The config is correct, I suspect that I deployed gitea recently and it wasn't cached yet. The main takeaway is that the files are downloaded more often than once in an eternity making better transporting more worthwhile.

> Diverging from upstream will render things redundant or even break such future updates.

None of those issues are resolved and the PRs don't look like they will be included in the next update.

> And this PR here is missing a VM test.

I don't think we can write a robust VM test that would have high confidence catching resource related issues without going completely overboard. The best test we can do is that someone deploys an update to their own instance and clicks around it for 10 seconds to see if anything major breaks.  

Also VM tests are not a hard requirement for services.

> Which isn't the case for Gitea.

The standard acme block is probably included but gitea specific there is nothing.

---

We can reduce complexity by not loading the files directly from disk. I don't think that this would make a real difference because we are only loading small files.
