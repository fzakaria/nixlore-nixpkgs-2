From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Fri, 10 Nov 2023 01:48:51 +0000
Message-ID: <256230.c1804950452@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1804950452
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe rename `"cuda"` into `"nvidia"` in the allowed patterns, and add a similar preset for AMD GPUs? I don't think we want to expose more than is required, and when we test ROCm we probably don't need `/dev/nvidia*`

> For example, how would users enable GPU tests on AMD GPUs?

Just as for any other hypothetical co-processor, they'd locally set `programs.nix-required-mounts.allowedPatterns.amdgpu.paths = [ "/dev/whatsitcalled" ...]` and write derivations with `requiredSystemFeatures = [ "amdgpu" ]`. But they also won't have to, because we can add the default
