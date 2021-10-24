From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sun, 24 Oct 2021 19:34:30 +0000
Message-ID: <133537.rc735160791@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc735125398@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc735125398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r735160791
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-ppd-files/patch-ppd-hook.sh b/pkgs/build-support/setup-hooks/patch-ppd-files/patch-ppd-hook.sh
> @@ -0,0 +1,192 @@
> [...]
> +# require shell or regex escaping (e.g. a backslash).
> +
> +function patchPpdFileCommands () {
> +
> +    local bin binnew binold binoldgrep cupspath path ppdroot ppdrootprefix
> +
> +    # we will store some temporary data here
> +    pushd "$(mktemp -d --tmpdir patch-ppd-file-commands.XXXX)"

You're sure this is required here?  The directory is created in `$TMP` and contains just some file lists, so not much space.  I guess Nix cleans up this directory after the build.  So even in the case of a failure, no TRAP should be needed to get rid of the directory.
