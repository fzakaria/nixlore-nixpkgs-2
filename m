From: "aqxa1" <aqxa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPU frequency governor selection in nixos-generate-config.pl is flawed.
Date: Mon, 31 Jul 2023 00:50:21 +0000
Message-ID: <176073.c1657336190@nixpkgs.nixlore.dev>
In-Reply-To: <176073@nixpkgs.nixlore.dev>
References: <176073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176073#issuecomment-1657336190
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`powersave` actually supports turbo boost with `amd_pstate` and `intel_pstate` so even that assumption of it being more secure won't hold in those cases.

~I'll add that I think `schedutil` makes sense, perhaps even as default. It's not really a perfect governor but at least it mostly behaves the same with all `cpufreq` drivers (unlike `performance` and `powersave`).~ My bad, forgot schedutil is not supported with all `intel_pstate`/`amd_pstate` configs.
