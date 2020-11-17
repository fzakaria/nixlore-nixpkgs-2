From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk11: package is huger than expected
Date: Tue, 17 Nov 2020 14:59:37 +0000
Message-ID: <104038.c728984728@nixpkgs.nixlore.dev>
In-Reply-To: <104038@nixpkgs.nixlore.dev>
References: <104038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104038#issuecomment-728984728
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am confused... Which openjdk are you pulling?
> 
> ```
> upstream_nix on  master λ nix-build -A openjdk11
> /nix/store/rmk1s78arwlmwc2vc9j493kkrzxjp121-openjdk-11.0.9+11
> 
> upstream_nix on  master λ find ./result/ -name 'libjvm.so' -exec ls -lah {} \;
> -r--r--r-- 1 tsteinbach tsteinbach 21M Dec 31  1969 ./result/lib/openjdk/lib/server/libjvm.so
> ```

You need to unpack the `java.base.jmod` archive in openjdk. The libjvm outside of the archive gets stripped automatically by our fixup phase.
