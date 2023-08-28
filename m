From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: move dll to output
Date: Mon, 28 Aug 2023 18:38:18 +0000
Message-ID: <251828.rc1307775842@nixpkgs.nixlore.dev>
In-Reply-To: <251828.rc1306726186@nixpkgs.nixlore.dev>
References: <251828@nixpkgs.nixlore.dev> <251828.rc1306726186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251828#discussion_r1307775842
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/win-dll-link.sh b/pkgs/build-support/setup-hooks/win-dll-link.sh
> @@ -1,15 +1,47 @@
> [...]
> +    # Use associative arrays as set
> +    local filesToChecks
> +    local filesDone
> +    declare -A filesToChecks # files that still needs to have their dependancies checked
> +    declare -A filesDone # files that had their dependancies checked and who is copied to the bin folder if found
> +
> +    markFileAsDone() {
> +        if [ "!${filesDone[$1]+a}" ]; then filesDone[$1]=a ; fi

you can apply the shellcheck commit to your PR https://github.com/NixOS/nixpkgs/commit/25d7d273ddc2f3ce218bb8f24aaa763aedbc62b4.patch
