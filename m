From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Thu, 05 May 2022 07:18:42 +0000
Message-ID: <119942.c1118245131@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1118245131
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a serious cost to creating more and fixed points and cycles every time we need something to depend on something else, and so I would urge caution.

@Ericson2314 do you think there is a substantial increase by using the cycle here? @roberth stats don't show any significant increase, about 0.5%. Is something missing there, maybe because the feature is not user throughout yet? It adds up, of course.

Just one remark I have about merging this now. I am in favor of the feature but I am not so sure about the timing. We're not too far away from branch-off (https://github.com/NixOS/nixpkgs/issues/165792), and while not a breaking change, this change has a large impact as many will want to adopt it, which can also be seen in the PR's being opened referring to this PR. Looking back, it is probably better to state when the PR is being merged (as was originally done) instead of just going ahead with merging.
