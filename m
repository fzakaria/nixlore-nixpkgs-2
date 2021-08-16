From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_17: init at 1.17.1
Date: Mon, 16 Aug 2021 22:17:57 +0000
Message-ID: <127519.rc689896587@nixpkgs.nixlore.dev>
In-Reply-To: <127519.rc656348346@nixpkgs.nixlore.dev>
References: <127519@nixpkgs.nixlore.dev> <127519.rc656348346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127519#discussion_r689896587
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

@zowoq this wasn't a nit, it's an attempt to try and document things for people going forwards and make it easier for folks to maintain go in nix long term.

If you're not going to address it here, doing so in a separate PR to the older go versions could be useful.
