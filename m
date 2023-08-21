From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow setuid and setgid wrappers to run in user namespaces
Date: Mon, 21 Aug 2023 15:24:19 +0000
Message-ID: <231673.c1686542293@nixpkgs.nixlore.dev>
In-Reply-To: <231673@nixpkgs.nixlore.dev>
References: <231673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231673#issuecomment-1686542293
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I understand from where you are coming, I would argue this qualifies definitely as a bug, even though we are adding features to the C wrapper, user namespaces are a classical feature of the Linux kernel and we kind of expect being able to run stuff in them without getting this hard to debug NixOS only error.

Nevertheless, given the code delta and actual "in-production" experience, I do not see this as a "high risk" backport contrary to other stuff I have seen being backported.

That being said, the next stable is in November, that is, in 3 months. If the actual "in-production" experience cannot be obtained fast enough, I would deem this to not be a priority because we would find ourselves dealing with stabilizing unstable.

> I personally don't think this should be backported. If you can't wait < half a year for a potentially breaking feature such as this one, you should not be using the stable channel.

Let's not urge people to use unstable :P — I think it's a valid demand and it's not a breaking change because I am almost certain no one is relying on the semantics of user namespace to make all wrapped NixOS software fail in those contexts :).

---

Either case, I do not see a big problem with such a backport, I only think it may be counterproductive given that 23.11 will land "soon" for some value of 'soon' and I would urge anyone who wants to use this in 23.05 to just apply the patch as a PR (no negotiation) or work towards getting a backport in (negotiation with stakeholders).
