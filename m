From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 15 Mar 2022 18:50:08 +0000
Message-ID: <164163.rc827310260@nixpkgs.nixlore.dev>
In-Reply-To: <164163.patch.532ebf6b579e@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev> <164163.patch.532ebf6b579e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r827310260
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

```suggestion
    file=${lib.escapeShellArg file} filter=${lib.escapeShellArg filter} expected=${lib.escapeShellArg expected}
```

`with` should not be used over the entire file.
