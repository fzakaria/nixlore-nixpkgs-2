From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Thu, 14 Oct 2021 21:27:30 +0000
Message-ID: <136777.c943748126@nixpkgs.nixlore.dev>
In-Reply-To: <136777@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#issuecomment-943748126
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply but it took me an age to build all the dependencies. The changes look good, for what I'm qualified to review, at least. Also, the basic custom-ca test is passing and re-enabling p11kit didn't bring back https://github.com/NixOS/nixpkgs/issues/126065, so far so good.

However, I noticed that MITMing Firefox with a system root CA doesn't work anymore, but I don't know for sure if this PR is related or it's due to some change upstream. Firefox should detect this and automatically enable `security.enterprise_roots.enabled`, but it doesn't and If I do that manually I still get `SEC_ERROR_UNKNOWN_ISSUER`.
