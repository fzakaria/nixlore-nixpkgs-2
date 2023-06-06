From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: clean up usages of `cp -n`
Date: Tue, 06 Jun 2023 01:39:36 +0000
Message-ID: <236109.c1577766692@nixpkgs.nixlore.dev>
In-Reply-To: <236109@nixpkgs.nixlore.dev>
References: <236109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236109#issuecomment-1577766692
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Madouura Do you know if `composable_kernel` was hitting the size limit before the workaround? I'm pretty convinced the workaround wasn't working in `rocfft` because hydra was considering all outputs for one derivation as part of the limit (I'm not 100% certain though).
> 
> and I'm pretty sure the separate derivation approach would still work if we replicated how `rocfft` quarters the generated source files by default, but I found it way simpler to just split by GPU target instead.
> 
> I think we might just be able to revert the workaround? Which would be easier maintenance-wise than adding patches to try to split out the build into multiple derivations.

If we don't put `ckProfiler` into it's own output, or just include it in the main output, yes it will hit the output limit.
