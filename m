From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Thu, 03 Oct 2024 09:44:26 +0000
Message-ID: <217119.c2390976842@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-2390976842
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I don't know of a patch, I discussed this previously and I *think* the following code needs to be changed to always return `true`, to bypass the capability check:

https://github.com/NVIDIA/open-gpu-kernel-modules/blob/ed4be649623435ebb04f5e93f859bf46d977daa4/kernel-open/nvidia/os-interface.c#L373-L376
