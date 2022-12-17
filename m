From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: revert a pair of upstream commits on i686
Date: Sat, 17 Dec 2022 19:05:00 +0000
Message-ID: <206582.rc1051443860@nixpkgs.nixlore.dev>
In-Reply-To: <206582.patch.07f24a5f58c4@nixpkgs.nixlore.dev>
References: <206582@nixpkgs.nixlore.dev> <206582.patch.07f24a5f58c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206582#discussion_r1051443860
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -112,6 +112,18 @@ stdenv.mkDerivation rec {
>        revert = true;
>      })
>    ]
> +  ++ lib.optionals stdenv.isi686 [
> +    (fetchpatch {
> +      url = "https://gitlab.com/qemu-project/qemu/-/commit/37656470f67398dd10101d7d940d660053f60ff5.diff";

```suggestion
      name = "revert-msr-core-thread-count-support.part-1.patch";
      url = "https://gitlab.com/qemu-project/qemu/-/commit/37656470f67398dd10101d7d940d660053f60ff5.diff";
```
