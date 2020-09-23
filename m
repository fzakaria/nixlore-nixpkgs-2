From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] truvari: 1.3.4 -> 2.0.2, add new dependencies & fix build
Date: Wed, 23 Sep 2020 00:11:45 +0000
Message-ID: <98283.rc493101835@nixpkgs.nixlore.dev>
In-Reply-To: <98283.patch.f1d249105763@nixpkgs.nixlore.dev>
References: <98283@nixpkgs.nixlore.dev> <98283.patch.f1d249105763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98283#discussion_r493101835
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bwa/default.nix b/pkgs/applications/science/biology/bwa/default.nix
> @@ -11,8 +11,15 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
> -    install -vD bwa $out/bin/bwa
> +    install -vD -t $out/bin bwa
> +    install -vD -t $out/lib libbwa.a
> +    install -vD -t $out/include bntseq.h
> +    install -vD -t $out/include bwa.h
> +    install -vD -t $out/include bwamem.h
> +    install -vD -t $out/include bwt.h

I don't feel strongly though
```suggestion
    install -vD -t $out/include bntseq.h bwa.h bwamem.h bwt.h
```
