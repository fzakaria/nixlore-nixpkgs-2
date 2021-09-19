From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: ensure tests run
Date: Sun, 19 Sep 2021 04:22:51 +0000
Message-ID: <138034.rc711680586@nixpkgs.nixlore.dev>
In-Reply-To: <138034.rc711611807@nixpkgs.nixlore.dev>
References: <138034@nixpkgs.nixlore.dev> <138034.rc711611807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138034#discussion_r711680586
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
> @@ -21,17 +24,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [
>      pkg-config unixtools.netstat expect socat
>      perl # for pod2man
>      autoreconfHook
> +
> +    # tests
> +    python3 which

upstream's configure checks for it (for tests), should we cross compile even if we did not run the tests, we still need to carry python.
