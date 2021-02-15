From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: add compute capabilities for CUDA 11
Date: Mon, 15 Feb 2021 16:39:37 +0000
Message-ID: <113207.c779336767@nixpkgs.nixlore.dev>
In-Reply-To: <113207@nixpkgs.nixlore.dev>
References: <113207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113207#issuecomment-779336767
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure in general what's feasible or not. Currently I have a timeout configured at 1 hours per drv and 2 hours for the whole nixpkgs-review (running on rather small hardware), but that's rather arbitrary and I'm willing to increase it.

Perhaps worse, I don't have my own binary cache configured (and the builders are ephemeral), so the fact that hydra doesn't build CUDA stuff means that my builder has to build quite a bit (currently I'm ssh'd in and it's working on nccl-2.7.8-1-cuda-10.2) even though you only changed pytorch. I know you've been working on a public binary cache for CUDA/HPC stuff (I think I remember this from discourse?), so perhaps when that's up I could plug r-rmcgibbo into that.
