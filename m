From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sun, 24 Oct 2021 19:32:48 +0000
Message-ID: <133537.rc735160623@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc735125324@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc735125324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r735160623
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-ppd-files/patch-ppd-hook.sh b/pkgs/build-support/setup-hooks/patch-ppd-files/patch-ppd-hook.sh
> @@ -0,0 +1,192 @@
> [...]
> +            binoldgrep='\(^\|[;&| '$'\t''"`(]\)'"$binoldgrep"'\($\|[);&| '$'\t''"`<>]\)'
> +            # this string is used to *quickly* filter out
> +            # unaffected files before the (slower) awk script runs;
> +            # note that a similar regex is build in the awk script;
> +            # if `binoldgrep` is changed, the awk script should also be checked
> +
> +            # create list of likely affected files
> +            xargs -0r  grep -lZ "$binoldgrep"  < ppds  > ppds-to-patch  ||  true

This is `grep`'s "fault": If it doesn't find anything, it returns 1.  `xargs` might call `grep` multiple times for different files.  Already one `grep` invocation without a match suffices for `xargs` to detect a non-zero exit status and return 123 in turn.  No matches are a permitted (and common) situation at this point.
I added a comment about this so others who might want to edit the script will be alerted.
