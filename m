From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: add option for OptiX
Date: Tue, 15 Dec 2020 19:01:12 +0000
Message-ID: <106888.c745498846@nixpkgs.nixlore.dev>
In-Reply-To: <106888@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888#issuecomment-745498846
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix-repl> (import <nixpkgs> {}).cudatoolkit 
> error: Package ‘cudatoolkit-10.2.89’ in /Users/veprbl/nixpkgs/pkgs/development/compilers/cudatoolkit/common.nix:214 has an unfree license (‘unfree’), refusing to evaluate.
> ```
Oh, I didn't even think of that. Good point. In that case, I'm personally in favor of keeping the option and having it follow `cudaSupport` by default, since:
- Anyone who has enabled `cudaSupport` will already have `allowUnfree = true`,
- Most users with NVIDIA GPUs are able to use OptiX but they might not know about the option, so having it be on by default seems like a good idea, and
- Anyone who doesn't want Blender itself to be unfree can always opt out.

Again, I don't feel very strongly about this, just putting my thoughts out there.
