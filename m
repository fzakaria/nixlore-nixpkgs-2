From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 07 May 2021 10:24:22 +0000
Message-ID: <104712.rc628099083@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc626616233@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc626616233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r628099083
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +      name = "${pname}-${version}";
> +
> +      paths = wordlistPackages;
> +
> +      dontUnpack = true;
> +
> +      propagatedBuildInputs = [ tree ];

My reasoning for this:
 * `tree` is referenced directly in the builder, so we don't need to specify it at build-time.
 * `tree` is present in cleartext in `$out`, so nix will find that reference and correctly deal with it.

Thus we don't need to specify it in `propagatedBuildInputs`
