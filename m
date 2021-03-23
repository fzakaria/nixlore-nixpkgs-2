From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Tue, 23 Mar 2021 02:58:12 +0000
Message-ID: <116570.rc599228137@nixpkgs.nixlore.dev>
In-Reply-To: <116570.patch.fbef268c3c7d@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.patch.fbef268c3c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r599228137
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  checkInputs = with python3Packages; [
> +    pytestCheckHook
> +    mock
> +  ];
> +  checkPhase = ''
> +    export HOME=$(mktemp -d)
> +
> +    # patch to skip all tests that do network access

Inspired by some other tests in this repo, this is a simple way to skip any test that does network access (which is 24/34 of them in this repo). Is this sort of thing acceptable here? Unfortunately the tests that do network access aren't confined to a particular directory, so they're hard to skip by name.

(The tests download actual data from an actual google photos account.)
