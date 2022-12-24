From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow load libnss tcb module
Date: Sat, 24 Dec 2022 22:17:58 +0000
Message-ID: <207547.c1364590045@nixpkgs.nixlore.dev>
In-Reply-To: <207547@nixpkgs.nixlore.dev>
References: <207547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207547#issuecomment-1364590045
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR as-is can definitely not land. We can't randomly dlopen .so files from `/run/current-system`, and even if we'd decide to, https://github.com/NixOS/nixpkgs/pull/111194 would be the more correct patch. I'll close this PR.

In any case, I don't think this NSS module is so different dispatching NSS lookups via ns(n)cd would not work, so this is the wrong approach.

---

I suspect a misconfiguration elsewhere.

> > su: Insufficient credentials to access authentication data
> 
> Where is this message coming from?

I did some digging, the message is coming from PAM.

---

I'll comment in your issue https://github.com/NixOS/nixpkgs/issues/109457 with how this could be approached.
