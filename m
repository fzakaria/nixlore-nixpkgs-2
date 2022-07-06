From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: fix bug with qt build
Date: Wed, 06 Jul 2022 02:07:43 +0000
Message-ID: <180252.rc914349159@nixpkgs.nixlore.dev>
In-Reply-To: <180252.patch.ad36639f4759@nixpkgs.nixlore.dev>
References: <180252@nixpkgs.nixlore.dev> <180252.patch.ad36639f4759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180252#discussion_r914349159
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
> @@ -6,10 +6,24 @@
> [...]
> +    name = pname;
> +    icon = "trackma";
> +    exec = name + " %u";
> +    desktopName = dname;
> +    type = "Application";
> +    categories = [ "Network" ];
> +    comment = pcomment;
> +    terminal = isTerminal;

Your code lacks elegance.

You are using `param = Xparam;`, and this is not a good practice in Nix code in general and Nixpkgs in particular. 
Usually you should use the same parameter name and `inherit` it.

```suggestion
  mkDesktopItem = name: desktopName: comment: terminal: makeDesktopItem {
    inherit name desktopName comment terminal;
    icon = "trackma";
    exec = name + " %u";
    type = "Application";
    categories = [ "Network" ];
```

(AFAIR the `rec` keyword is superfluous here.)
