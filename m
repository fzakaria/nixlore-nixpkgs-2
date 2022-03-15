From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 15 Mar 2022 20:25:29 +0000
Message-ID: <164163.rc827381060@nixpkgs.nixlore.dev>
In-Reply-To: <164163.rc827310260@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev> <164163.rc827310260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r827381060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/lib.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/lib.nix
> @@ -19,12 +20,14 @@ rec {
>    '';
>  
>    expectSomeLineContainingYInFileXToMentionZ = file: filter: expected: ''
> -    if ! cat "${file}" | grep "${filter}"; then
> -        ${fail "The file “${file}” should include a line containing “${filter}”."}
> +    file=${escapeShellArg file} filter=${escapeShellArg filter} expected=${escapeShellArg expected}

GitHubs search is trash so I will never find it but `with something` over the entire file is a big performance impact especially on large files like modules. Best to not introduce more usages of it or keep them small.
