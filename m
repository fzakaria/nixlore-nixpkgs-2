From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rWrapper and rstudioWrapper: adding .site files
Date: Wed, 25 Jan 2023 19:46:11 +0000
Message-ID: <209833.c1404142891@nixpkgs.nixlore.dev>
In-Reply-To: <209833@nixpkgs.nixlore.dev>
References: <209833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209833#issuecomment-1404142891
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo - thanks in advance for taking a look at this. The .site files are the standard way of managing standard initialization settings for R. I hacked something together with some reference to other packages like slurm, but I'm open to rewriting this PR if there's a better way.

Some simple examples of how these files would be used include:
- Rprofile.site to include common functions to be initialized for all RSessions
- Rprofile.site to set default slurm templates, e.g. options(clustermq.scheduler = "SLURM", clustermq.template = "slurm.tmpl"), where slurm.tmpl is defined elsewhere in the nix inputs
- Renviron to set default environment variables, e.g. MKL_NUM_THREADS or other user environment variables relevant to R sessions
