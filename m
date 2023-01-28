From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfabric: revert to 1.15.1
Date: Sat, 28 Jan 2023 07:11:19 +0000
Message-ID: <212961.r1273834530@nixpkgs.nixlore.dev>
In-Reply-To: <212961@nixpkgs.nixlore.dev>
References: <212961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212961#pullrequestreview-1273834530
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MPI generally uses specific networking interfaces and may need some tuning at runtime. It frequently fails if the runtime options are not adapted to the code and the hardware configuration. So, I think that the failure should be analyzed upstream before trying to downgrade the libfabric that should normally not be used on a testing host that does not have low latency networking interfaces . I made some suggestions in the #212220 issue
