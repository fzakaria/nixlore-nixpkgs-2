From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.18.8 -> 1.19.1
Date: Thu, 10 Sep 2020 19:17:33 +0000
Message-ID: <96446.c690652119@nixpkgs.nixlore.dev>
In-Reply-To: <96446@nixpkgs.nixlore.dev>
References: <96446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96446#issuecomment-690652119
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb Your comprehension of the issue is correct. The important thing is that users understand that this _might_ cause cluster breakage, depending on how cluster certificates are issued.

Users that have `easyCerts = true` we got covered (1), but other custom setups are out of our hands, hence the warning. 

re 1) Actually this is not entirely true, because easyCerts users still need to rotate/re-issue their certificates. I don't know if we need to write a specific guide for that?
That said; I agree that something like your generic wording followed by a link to the k8s release notes should be sufficient.
