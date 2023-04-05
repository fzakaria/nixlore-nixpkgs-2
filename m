From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: bump cudaPackages_11 -> cudaPackages_12
Date: Wed, 05 Apr 2023 15:50:43 +0000
Message-ID: <222778.c1497721839@nixpkgs.nixlore.dev>
In-Reply-To: <222778@nixpkgs.nixlore.dev>
References: <222778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222778#issuecomment-1497721839
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this bump happen after https://github.com/NixOS/nixpkgs/issues/220341?

I guess the bump will happen as soon as someone opens the bump PR and runs a nixpkgs-review on it (with `--extra-nixpkgs-config { cudaSupport = true; }`, which is going to be very compute-intensive). Right now the concern is that pytorch doesn't yet support CUDA12, but there are probably others, which is why the safest way to see whether we can update is by trial.

There's no reason we couldn't first update to 11.8: that would likely cause fewer regressions than 12, and would enable you to fix xgboost without resorting to overrides. Still, we'd have to run the builds first
