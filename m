From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Wed, 13 Oct 2021 10:16:23 +0000
Message-ID: <141264.rc727912896@nixpkgs.nixlore.dev>
In-Reply-To: <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.patch.6c7a6bf895f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r727912896
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -0,0 +1,143 @@
> [...]
> +                (split "\n"
> +                  (head
> +                    (match regex
> +                      (readFile (patch-src + "/rules.mak"))))))));
> +    in
> +    {
> +      patches = old.patches ++ (with builtins;
> +        map (x: patch-src + (head x))

Maybe it is better to use [lib.pipe](
https://github.com/NixOS/nixpkgs/blob/969817530539459bd39b71041f6c8b57f5cbf680/lib/trivial.nix#L32-L61)
