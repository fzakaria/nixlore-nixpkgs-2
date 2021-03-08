From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 08 Mar 2021 22:53:36 +0000
Message-ID: <104712.rc589808950@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc589672483@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc589672483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r589808950
X-GitHub-Login: Pamplemousse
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

> Why is it included passively (via passthru) in the derivation?

Because I didn't (and still don't) know another way to have `security-wordlists` to both have `.pkgs.<...>` and `.withLists`.

There are two usages for this package:
  * one as a package to use, via `wordlists` and `wordlists_path` shell commands
  * one to allow a specific wordlist to be used a requirement in a derivation: e.g. `buildInputs = [ security-wordlists.pkgs.nmap ]`

> Why not simply returning a function, which takes withLists as input.

I am not too certain I understand what you propose, but it seems that having a function to take `withLists` as input would break the second case.
