From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: clarify that meta.timeout is only for Hydra
Date: Mon, 29 May 2023 05:16:01 +0000
Message-ID: <234426.rc1208905302@nixpkgs.nixlore.dev>
In-Reply-To: <234426.patch.c64d9a387853@nixpkgs.nixlore.dev>
References: <234426@nixpkgs.nixlore.dev> <234426.patch.c64d9a387853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234426#discussion_r1208905302
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -182,7 +182,7 @@ runCommand "my-package-test" {
>  
>  ### `timeout` {#var-meta-timeout}
>  
> -A timeout (in seconds) for building the derivation. If the derivation takes longer than this time to build, it can fail due to breaking the timeout. However, all computers do not have the same computing power, hence some builders may decide to apply a multiplicative factor to this value. When filling this value in, try to keep it approximately consistent with other values already present in `nixpkgs`.
> +A timeout (in seconds) for building the derivation. If the derivation takes longer than this time to build, Hydra will fail it due to breaking the timeout. However, all computers do not have the same computing power, hence some builders may decide to apply a multiplicative factor to this value. When filling this value in, try to keep it approximately consistent with other values already present in `nixpkgs`.

Could we change this to what the commit message says and prefix the paragraph with something like "This field is only used by Hydra" (and link to some description of what Hydra is and why it matters here)?
