From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop -l$NIX_BUILD_CORES
Date: Fri, 18 Nov 2022 00:30:57 +0000
Message-ID: <192447.c1319394221@nixpkgs.nixlore.dev>
In-Reply-To: <192447@nixpkgs.nixlore.dev>
References: <192447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192447#issuecomment-1319394221
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann I do not think that would be a reasonable utilization of my hardware (EDIT: for reference, 16c/32t, so high enough that I can get a lot of parallelism out of it, though not nearly as high as many build servers). For instance, one thing I find myself doing often is rebuilding NixOS with a new variation of systemd. Such builds come with long periods where a single derivation could be using all my cores, and long periods where there are many derivations building at the same time. There is no single `cores` and `max-jobs` combination that will allow me to fully utilize my hardware for these builds without `make -l $N`.

Similarly, cgroups would not help, as I understand it. They can't stop `make` from spawning new processes, and each of those uses memory; enough that yesterday my 64GB desktop OOM'd and killed my builds multiple times (while my desktop was going completely unresponsive). Cgroups could be used to limit the memory usage of a build, but that will result in *failures* instead of builds simply choosing to use less memory by spawning fewer processes.
