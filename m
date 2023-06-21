From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Wed, 21 Jun 2023 15:53:31 +0000
Message-ID: <232963.c1601097750@nixpkgs.nixlore.dev>
In-Reply-To: <232963@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#issuecomment-1601097750
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding of `knownVulnerabilities` was that it's to be used when an update can't be done instead for an extended period of time.
> 
> I don't think we'll take unusually long here.

`knownVulnerabilities` is whenever there's a known vulnerability, it's not "it will take long or not", it's "here's the actual fresh metadata on something" in the best effort basis.

Even if k3s released 1.27.2 tomorrow, if we do backport and fancy things stuff like that, it is hard to track what is vulnerable and what is not, so we attach the metadata, and we remove it in timely fashion when the upgrade is out.

> Also, mind referencing the CVEs? If it's something that can be attacked without already having k8s api credentials, that's probably worth something more drastic, but if it's like what I linked above, that requires an attacker to already be able to configure k8s volume mounts and run arbitrary containers, I'm a bit less worried. People running untrusted multi-tenant k8s clusters are the minority.

If we have CVE data, and they are not obviously absurd, I feel like this is not our place to decide in the stead of our users what constitute an acceptable risk or not.

But I'm not part of security team, so I might be wrong about that. I will just page @NixOS/security to let them handle it.
