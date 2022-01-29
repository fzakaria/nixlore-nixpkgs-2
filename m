From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 29 Jan 2022 09:52:07 +0000
Message-ID: <144306.rc795033781@nixpkgs.nixlore.dev>
In-Reply-To: <144306.rc794983324@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev> <144306.rc794983324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r795033781
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/findimagedupes/default.nix b/pkgs/development/perl-modules/findimagedupes/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  };
> +
> +  # Work around the "unpacker appears to have produced no directories"
> +  setSourceRoot = "sourceRoot=`pwd`";
> +
> +  nativeBuildInputs = [ makeWrapper installShellFiles perlPackages.PodMarkdown ];
> +
> +  buildInputs = [ perl ] ++ (with perlPackages; [

without this it throws:
```
/home/user/.nix-profile/bin/findimagedupes: /nix/store/5w6rgxdanp5iszg3rfqgfx9131drxixj-findimagedupes-2.19.1/bin/.findimagedupes-wrapped: /usr/bin/perl: bad interpreter: No such file or directory
/home/user/.nix-profile/bin/findimagedupes: line 3: /nix/store/5w6rgxdanp5iszg3rfqgfx9131drxixj-findimagedupes-2.19.1/bin/.findimagedupes-wrapped: Success
```
