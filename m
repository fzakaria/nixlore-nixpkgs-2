From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: default name to "" when root isn't a path in developPackage
Date: Sat, 07 Nov 2020 11:54:33 +0000
Message-ID: <103063.c723436792@nixpkgs.nixlore.dev>
In-Reply-To: <103063@nixpkgs.nixlore.dev>
References: <103063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103063#issuecomment-723436792
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows one to set root to store paths, for instance the output of
gitignoreSource.

On Sat, Nov 7, 2020, 7:24 PM Dennis Gosnell <notifications@github.com>
wrote:

> *@cdepillabout* commented on this pull request.
> ------------------------------
>
> In pkgs/development/haskell-modules/make-package-set.nix
> <https://github.com/NixOS/nixpkgs/pull/103063#discussion_r519167183>:
>
> > @@ -230,7 +230,7 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
>      # build that package.
>      developPackage =
>        { root
> -      , name ? builtins.baseNameOf root
> +      , name ? if builtins.typeOf root == "path" then builtins.baseNameOf root else ""
>
> When would you want this? root gets passed to callCabal2nix, so it looks
> like it has to be a path?
>
> What bug are you trying to fix here?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/103063#pullrequestreview-525646500>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXABMHX7KQCYKMBUOJDSOUU5PANCNFSM4TNQP45A>
> .
>
