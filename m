From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: allow adding custom wordlists
Date: Fri, 03 Mar 2023 14:34:33 +0000
Message-ID: <217318.rc1124539998@nixpkgs.nixlore.dev>
In-Reply-To: <217318.rc1122319707@nixpkgs.nixlore.dev>
References: <217318@nixpkgs.nixlore.dev> <217318.rc1122319707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217318#discussion_r1124539998
X-GitHub-Login: beardhatcode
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

I do not understand your question 100%. But the spelling files need to be in the right directory or they will not get loaded, and there is also no config option like `--custom-spelling` or env variable to change the paths. 

What we could do is expose this option trough a nixos module as well. This is a (precompiled) Java package so it does not take long if people want to customize this.
