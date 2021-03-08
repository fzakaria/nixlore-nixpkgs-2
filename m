From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 08 Mar 2021 19:01:05 +0000
Message-ID: <104712.rc589672483@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r589672483
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +in let
> +  # Given an array of wordlist packages,
> +  # return an array of bash commands to create symlinks to the files shared by each package.
> +  allLinksCommandFor = wordlistPackages:
> +    lib.concatStringsSep "\n" (builtins.map (x: "ln -s ${x}/share/${x.passthru.shared} $out/share/${x.passthru.shared}") wordlistPackages);
> +
> +in let
> +  packageConstructor = { withLists ? null, wordlistPackages ? [] }:

This handling of `withLists` irritates me a bit. Why is it included passively (via passthru) in the derivation? Why not simply returning a function, which takes `withLists` as input. The outer derivation is effectively empty, and does nothing besides passing the `withLists` attribute thru.
