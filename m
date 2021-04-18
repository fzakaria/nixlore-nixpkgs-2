From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remake: 4.1 -> 4.3
Date: Sun, 18 Apr 2021 09:54:31 +0000
Message-ID: <119737.rc615373562@nixpkgs.nixlore.dev>
In-Reply-To: <119737.rc615353226@nixpkgs.nixlore.dev>
References: <119737@nixpkgs.nixlore.dev> <119737.rc615353226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119737#discussion_r615373562
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/remake/default.nix b/pkgs/development/tools/build-managers/remake/default.nix
> @@ -1,27 +1,68 @@
> [...]
>  
>    patches = [
>      ./glibc-2.27-glob.patch
> +    # remake tries to rsync the translations
> +    # file from http://translationproject.org/latest/make
> +    # to the po/ directory
> +    # but the below postPatch does already that
> +    ./no-rsync.patch

No, I was just screaming because upstream rsyncs stuff from the internet at build time (https://github.com/rocky/remake/issues/46). :smile:
