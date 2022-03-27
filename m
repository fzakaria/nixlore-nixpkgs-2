From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: 0.3 -> unstable-2022-03-22
Date: Sun, 27 Mar 2022 21:36:47 +0000
Message-ID: <165342.rc835965788@nixpkgs.nixlore.dev>
In-Reply-To: <165342.patch.af670b2992b1@nixpkgs.nixlore.dev>
References: <165342@nixpkgs.nixlore.dev> <165342.patch.af670b2992b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165342#discussion_r835965788
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -1,68 +1,87 @@
> [...]
> +      LD=${stdenv.cc.targetPrefix}ld
> +      OBJCOPY=${stdenv.cc.targetPrefix}objcopy
> +      ADDR2LINE=${bintools-unwrapped}/bin/addr2line
> +      "MKDIR=mkdir -p"
> +      )
> +   '';
> +  rm -r third_party/gcc
> +  */

```suggestion
```
`preBuild2` isn't a thing and the `rm` line is ambiguous since it's not marked as `prePatch`. I agree with the intent but I think the commit history is enough to preserve this information as of now.
