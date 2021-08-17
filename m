From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_17: init at 1.17.1
Date: Tue, 17 Aug 2021 00:57:44 +0000
Message-ID: <127519.rc689956488@nixpkgs.nixlore.dev>
In-Reply-To: <127519.rc656348346@nixpkgs.nixlore.dev>
References: <127519@nixpkgs.nixlore.dev> <127519.rc656348346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127519#discussion_r689956488
X-GitHub-Login: Xe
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

no vendor checks is apparently from here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/go_no_vendor_checks.patch
