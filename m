From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 15 Mar 2022 18:52:35 +0000
Message-ID: <164163.rc827312385@nixpkgs.nixlore.dev>
In-Reply-To: <164163.rc827310260@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev> <164163.rc827310260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r827312385
X-GitHub-Login: ncfavier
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

Is there prior discussion on this? I feel like `with lib` and `with builtins` are acceptable.
