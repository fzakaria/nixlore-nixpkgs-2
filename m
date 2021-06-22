From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_17: init at 1.17.1
Date: Tue, 22 Jun 2021 15:42:12 +0000
Message-ID: <127519.rc656348346@nixpkgs.nixlore.dev>
In-Reply-To: <127519.patch.28bc3d396f5f@nixpkgs.nixlore.dev>
References: <127519@nixpkgs.nixlore.dev> <127519.patch.28bc3d396f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127519#discussion_r656348346
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
> @@ -0,0 +1,278 @@
> [...]
> +    # TestCurrent fails because Current is not implemented on Darwin
> +    sed -i 's/TestCurrent/testCurrent/g' src/os/user/user_test.go
> +    sed -i 's/TestLookup/testLookup/g' src/os/user/user_test.go
> +
> +    touch $TMPDIR/group $TMPDIR/hosts $TMPDIR/passwd
> +  '';
> +
> +  patches = [

Can we document why the non-test patches exist? Going history diving gets increasingly complicated as stuff moves across versions (especially deprecated ones).

I'm especially a little worried about things like the no vendor checks being enabled by default, and the SSL cert file change, because it means binaries built on nixos are not the same as those built on non-nix systems.
