From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: allow adding custom wordlists
Date: Fri, 03 Mar 2023 21:16:37 +0000
Message-ID: <217318.rc1125017951@nixpkgs.nixlore.dev>
In-Reply-To: <217318.rc1122319707@nixpkgs.nixlore.dev>
References: <217318@nixpkgs.nixlore.dev> <217318.rc1122319707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217318#discussion_r1125017951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/languagetool/default.nix b/pkgs/tools/text/languagetool/default.nix
> @@ -1,12 +1,29 @@
> [...]
> +, extraSpelling ? { } # Custom spelling { en = ["multithreading" "quadtree"]; global=["Nixos"];}
> +}:
> +let
> +  mkSpellFile = lang: data: writeTextFile {
> +    name = "spelling_custom_" + lang + ".txt";
> +    text = builtins.concatStringsSep "\n" data;
> +  };
> +  mkCustomSpellPath = lang: "$out/share/org/languagetool/resource/" +

We can always patch the directory where the spelling files are searched for. Inside of the nix store is usually not the right location.



> This is a (precompiled) Java package

Maybe it should be build from source instead or we use dangling symlinks?
