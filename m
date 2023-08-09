From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Wed, 09 Aug 2023 06:02:59 +0000
Message-ID: <245670.rc1287988586@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1287848004@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1287848004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1287988586
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  '';
> +
> +  preCheck = ''
> +    # Allow the tests to run `nbqa` itself from the path
> +    export PATH="$out/bin":"$PATH"
> +  '';
> +
> +  nativeCheckInputs = [

appreciate your patience !

as for `nativeCheckInputs` splitting into two list was optional suggestion, I will try to me more explicit about suggestions in the future. 

derivation would still use correct (application) `black` if whole list had `with python.pkgs`. and actually would also work with `black` from `python.pkgs` (library)

as for duplication/deduplication using `with;`  eg  `[ a.b a.c ];` vs  `with a; [ b c ];` 
maybe we should add something to https://nixos.org/manual/nixpkgs/stable/#chap-conventions ? to make it easier for both authors and reviewers to apply conventions. maybe @mweinelt can suggest how we can improve this area.

otherwise, thank you taking your time, hopefully future PRs will become more straightforward
