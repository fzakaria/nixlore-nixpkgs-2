From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable AMD SME, SEV, SEV-SE, SEV-SNP on x86_64
Date: Wed, 21 Dec 2022 07:36:59 +0000
Message-ID: <203908.c1360956830@nixpkgs.nixlore.dev>
In-Reply-To: <203908@nixpkgs.nixlore.dev>
References: <203908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203908#issuecomment-1360956830
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, make sure to have
> 
> ```
> CONFIG_CRYPTO_DEV_CC=m
> CONFIG_KVM_AMD=m
> ```
> 
> to workaround fw loading issue

Can you explain what you mean here with *workaround fw loading issue*?

I have some intuition that this might have been the cause of a hang during stage-1 on the Steam Deck (though using the vendor kernel based on 5.13).

Relatedly: was this tested on previous LTSes, especially when early KMS is enabled (`amdgpu` in stage-1)?
