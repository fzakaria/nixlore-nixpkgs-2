From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.70.0 -> 1.71.0
Date: Thu, 20 Jul 2023 14:08:12 +0000
Message-ID: <243283.rc1269518032@nixpkgs.nixlore.dev>
In-Reply-To: <243283.rc1263979111@nixpkgs.nixlore.dev>
References: <243283@nixpkgs.nixlore.dev> <243283.rc1263979111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243283#discussion_r1269518032
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -56,7 +56,7 @@ rec {
>      # binaries. The lib.rmeta object inside the ar archive should contain an
>      # .rmeta section, but it is removed. Luckily, this doesn't appear to be an
>      # issue for Rust builds produced by Nix.
> -    dontStrip = stdenv.isDarwin;
> +    dontStrip = true;

on x86_64-linux, with the patch cherry-picked to master (4eb70719070a576051bad0bcbea9242798cba5e2), checked with `nix path-info -hs`

```
/nix/store/1c5vyn3dvra7jxjq2f9dmcpdcnlb979b-rustc-bootstrap-1.70.0       551.0M
/nix/store/ai9r1rpvqp7scjxq7ima61qim4hv5q9w-rustc-bootstrap-1.70.0       466.2M
```

There is a noticeable increase, but not sure how much it matters since it is already `dontStrip` on darwin, and this is also the boostrap binary
