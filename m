From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] De-lint lib/tests scripts
Date: Fri, 26 Nov 2021 02:34:59 +0000
Message-ID: <147412.rc757194830@nixpkgs.nixlore.dev>
In-Reply-To: <147412.rc757191319@nixpkgs.nixlore.dev>
References: <147412@nixpkgs.nixlore.dev> <147412.rc757191319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147412#discussion_r757194830
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -13,126 +16,121 @@ fail=0
> [...]
>          echo 2>&1 "error: Expected error code, got exit code 0, while evaluating"
>          reportFailure "$@"
> -        return 1
>      else
>          if echo "$err" | grep -zP --silent "$errorContains" ; then
> -            pass=$((pass + 1))
> -            return 0;
> +            ((++pass))

ShellCheck doesn't detect any of these changes. I removed the semicolon because it's unnecessary noise, I removed the `return` because the return code isn't used, and I changed from `pass=$((pass + 1))` to `((++pass))` because I've had to do that elsewhere to ensure that I don't get a zero arithmetic result, which results in a non-zero exit code.
