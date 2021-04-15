From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.examples.amd64-netbsd: add warning
Date: Thu, 15 Apr 2021 09:53:42 +0000
Message-ID: <119523.rc613928830@nixpkgs.nixlore.dev>
In-Reply-To: <119523.patch.80cba4415812@nixpkgs.nixlore.dev>
References: <119523@nixpkgs.nixlore.dev> <119523.patch.80cba4415812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119523#discussion_r613928830
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -248,8 +248,7 @@ rec {
>  
>    # BSDs
>  
> -  # Deprecate
> -  amd64-netbsd = x86_64-netbsd;
> +  amd64-netbsd = lib.warn "The amd64-netbsd system example is deprecated.  Use x86_64-netbsd instead." x86_64-netbsd;

nittiest nitpick. Not a strong preference but this what we use in nixpkgs:

```suggestion
  amd64-netbsd = lib.warn "The amd64-netbsd system example is deprecated. Use x86_64-netbsd instead." x86_64-netbsd;
```
