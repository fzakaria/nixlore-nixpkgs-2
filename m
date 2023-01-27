From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Fri, 27 Jan 2023 19:28:41 +0000
Message-ID: <209099.rc1089345969@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1069177623@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1069177623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1089345969
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.nix b/lib/path/tests/prop.nix
> @@ -57,4 +67,33 @@ let
> [...]
> +
> +  # Check the properties for all lists of strings
> +  subpathJoinCheckAll =
> +    assert all subpathJoinCheck lists;
> +    null;
> +
> +in builtins.seq subpathJoinCheckAll
> +  (genAttrs strings normaliseAndCheck)

I think it would be better to just drop the property tests from this PR. I don't want to have this be blocked on improved property tests. There's still unit tests as well.
