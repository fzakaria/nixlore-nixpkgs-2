From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Thu, 08 Dec 2022 16:32:04 +0000
Message-ID: <204125.c1342986869@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1342986869
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested rusticl with luxmark?
> 
> I rebased my overlay with yours' mesa + 22.3 branch. When I have `/run/opengl-drivers/etc/OpenCL/vendors/rusticl.icd` it crashes with:
> 
> ```
> mesa: CommandLine Error: Option 'limited-coverage-experimental' registered more than once!
> LLVM ERROR: inconsistency in registered CommandLine options
> ```
> 
> Otherwise, it works.

It looks like trying to load multiple LLVMs in the same process makes things explode, both with Intel and with ROCm. We need to settle on one LLVM version for everything, or have exactly one ICD at a time...
