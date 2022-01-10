From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.elegy: init at 0.8.4
Date: Mon, 10 Jan 2022 07:28:57 +0000
Message-ID: <154115.c1008602054@nixpkgs.nixlore.dev>
In-Reply-To: <154115@nixpkgs.nixlore.dev>
References: <154115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154115#issuecomment-1008602054
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`einops` test issue could be either non-deterministic or dependencies-dependent, hence I guess I got 'lucky' and it built locally the last time? I'm able to reproduce it locally at current `nixpkgs` master, though.

Logs show that `pytorch` is stuck at the inference step with multiple hundreds % of CPU usage, this seems similar to https://discuss.pytorch.org/t/pytorch-cpu-hangs-on-nn-linear/17748/4 and setting `OMP_NUM_THREADS=1`, as suggested in that thread, does seem to help. Added this work-around to this PR, please check if that helps on your side as well.
