From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 17:42:41 +0000
Message-ID: <240433.rc1248124796@nixpkgs.nixlore.dev>
In-Reply-To: <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248124796
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +368,1016 @@ rec {
> [...]
> +      libxml2 = super.libxml2.override { pythonSupport = false; };
> +
> +      ninja = super.ninja.override { buildDocs = false; };
> +
> +      python3 = super.python3Minimal;
> +
> +      darwin = super.darwin.overrideScope (selfDarwin: superDarwin: {
> +        inherit (prevStage.darwin) system_cmds;

My brain struggles to understand the difference between `prevStage.darwin` and `superDarwin`. I see that `signingUtils` a few lines down is defined as:
```
= prevStage.darwin.signingUtils.override
```
while `binutils` a further few lines down is defined as:
```
= superDarwin.binutils.override
```

Can you help me understand?
