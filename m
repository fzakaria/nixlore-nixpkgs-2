From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make `-l` overridable
Date: Mon, 24 May 2021 09:43:53 +0000
Message-ID: <124166.c846921706@nixpkgs.nixlore.dev>
In-Reply-To: <124166@nixpkgs.nixlore.dev>
References: <124166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124166#issuecomment-846921706
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of `max-jobs`, though that doesn't really help. In general all nix related builds are basically serialized due to the usage of `-l`. Just throwing a bigger `max-jobs` won't help with that, as regardless of number of jobs that nix tries to run in parallel, `make` will now do more, just because the system load is above the threshold that is dictated by `cores`.
