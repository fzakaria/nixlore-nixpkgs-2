From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: wrap so it can find system libraries
Date: Sun, 24 Sep 2023 23:41:27 +0000
Message-ID: <257158.rc1335263644@nixpkgs.nixlore.dev>
In-Reply-To: <257158.patch.77bf1395d6c5@nixpkgs.nixlore.dev>
References: <257158@nixpkgs.nixlore.dev> <257158.patch.77bf1395d6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257158#discussion_r1335263644
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -1,54 +1,36 @@
> [...]
> +      mkdir -p $out/nix-support
> +      substituteAll "${bintools-wrapper}/add-flags.sh" $out/nix-support/add-flags.sh
> +      substituteAll "${bintools-wrapper}/add-hardening.sh" $out/nix-support/add-hardening.sh
> +      substituteAll "${bintools-wrapper-common}/utils.bash" $out/nix-support/utils.bash
> +    done
> +  '';
>  
>    meta = with lib; {

Does this even work in `symlinkJoin`? :D
