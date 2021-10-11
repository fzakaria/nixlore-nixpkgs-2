From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added support for TPM to OVMF
Date: Mon, 11 Oct 2021 15:11:30 +0000
Message-ID: <141236.c940118306@nixpkgs.nixlore.dev>
In-Reply-To: <141236@nixpkgs.nixlore.dev>
References: <141236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141236#issuecomment-940118306
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` didn't trigger any rebuilds, but rebuilding it manually worked fine. Tested the result `OVMF_CODE.fd` file on my Windows 10 VM, and while I didn't tested the TPM part itself, it is still reporting that it is Secure Boot enabled (I did a `OVMF.override { secureBoot = true; tpmSupport = true; }`), so it seems fine.
> 
> BTW, right now there is no way to use this package unless you manually create an overlay, but this will generate a local build. I think it would be nice to expose this to `all-packages` so we could have a hydra cache of this artifact. To avoid breaking changes, I would propose:
> 
> ```
>   OVMF = callPackage ../applications/virtualization/OVMF { };
>   OVMF-CSM = OVMF.override { csmSupport = true; };
>   OVMF-secureBoot = OVMF.override { secureBoot = true; };
>   OVMF-secureBootTpm = OVMF.override { secureBoot = true; tpmSupport = true; };
> ```
> 
> WDYT @witchof0x20 ?
> 
> Anyway, tested and approved.

Sounds good to me! I went ahead and added that change
