From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: fix lkl-hijack on aarch64 with gcc10+
Date: Tue, 07 Mar 2023 15:47:47 +0000
Message-ID: <220002.rc1128086986@nixpkgs.nixlore.dev>
In-Reply-To: <220002.patch.5d6b2ea5fb73@nixpkgs.nixlore.dev>
References: <220002@nixpkgs.nixlore.dev> <220002.patch.5d6b2ea5fb73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220002#discussion_r1128086986
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lkl/default.nix b/pkgs/applications/virtualization/lkl/default.nix
> @@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
>    #   crypto/jitterentropy.c:54:3: error: #error "The CPU Jitter random number generator must not be compiled with optimizations. See documentation. Use the compiler switch -O0 for compiling jitterentropy.c."
>    hardeningDisable = [ "format" "fortify" ];
>  
> +  NIX_CFLAGS_LINK = "-lgcc_s";

```suggestion
  env.NIX_CFLAGS_LINK = "-lgcc_s";
```

Passing this explicitly as an environment variable is preferred.
