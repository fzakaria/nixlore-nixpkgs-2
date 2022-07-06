From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support
Date: Wed, 06 Jul 2022 20:58:05 +0000
Message-ID: <179823.rc915250492@nixpkgs.nixlore.dev>
In-Reply-To: <179823.rc912328289@nixpkgs.nixlore.dev>
References: <179823@nixpkgs.nixlore.dev> <179823.rc912328289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179823#discussion_r915250492
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -13,8 +21,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Disable 4 test cases that fail in a sandbox
> -  patches = [ ./disable-failing-tests.patch ];
> +  patches = [
> +    # Disable 4 test cases that fail in sandbox
> +    ./disable-failing-tests.patch
> +    # Allow reading tokens from a relative path, see #167994
> +    ./relative-token-path.patch

"Attack vectors" people told me:

* The tool running as root (for example via sudo) could load an unprivileged file which is not relevant because it's not our job to check the environment, the user could set LD_PRELOAD as well. Also sudo should drop these
* systemd-cryptsetup could be used as a setuid binary (why would anyone do that in the first place), it might load .so files from LD_LIBRARY_PATH. Irrelevant as using setuid ignores `LD_LIBRARY_PATH` via the secure-execution mode

(and yes, I explained the irrelevance of these about 1000 times already in different communication formats)
