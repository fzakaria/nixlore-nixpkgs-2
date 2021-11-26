From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] De-lint lib/tests scripts
Date: Fri, 26 Nov 2021 02:20:43 +0000
Message-ID: <147412.rc757191319@nixpkgs.nixlore.dev>
In-Reply-To: <147412.patch.44a15ab801fe@nixpkgs.nixlore.dev>
References: <147412@nixpkgs.nixlore.dev> <147412.patch.44a15ab801fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147412#discussion_r757191319
X-GitHub-Login: SuperSandro2000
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

Do you remember under which number shellcheck suggests that?
