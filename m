From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: allow adding custom wordlists
Date: Sat, 04 Mar 2023 11:28:47 +0000
Message-ID: <217318.rc1125445736@nixpkgs.nixlore.dev>
In-Reply-To: <217318.rc1122319707@nixpkgs.nixlore.dev>
References: <217318@nixpkgs.nixlore.dev> <217318.rc1122319707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217318#discussion_r1125445736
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

If a patch were to be used to do this, this would be the place:

https://github.com/languagetool-org/languagetool/blob/466b24579d4e1dbac15148523c1b8841265a4629/languagetool-core/src/main/java/org/languagetool/rules/spelling/SpellingCheckRule.java#L413

But I do not have time for this now, so maybe only the version bump should be done for now. And if I have time in a couple of months, I could look into this.
