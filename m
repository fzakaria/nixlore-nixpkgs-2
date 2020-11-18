From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kenlm: init at unstable-2020-11-14
Date: Wed, 18 Nov 2020 00:21:15 +0000
Message-ID: <103858.rc525612524@nixpkgs.nixlore.dev>
In-Reply-To: <103858.patch.9e5bf5765ed7@nixpkgs.nixlore.dev>
References: <103858@nixpkgs.nixlore.dev> <103858.patch.9e5bf5765ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103858#discussion_r525612524
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/kenlm/default.nix b/pkgs/tools/text/kenlm/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +      Querying is fast and low-memory, as shown in the paper:
> +
> +      KenLM: Faster and Smaller Language Model Queries
> +      Kenneth Heafield. WMT at EMNLP, Edinburgh, Scotland, United Kingdom, 30—31 July, 2011.
> +    '';
> +    homepage = "https://kheafield.com/code/kenlm/";
> +    license = stdenv.lib.licenses.lgpl21Plus;

`stdenv.lib` is already in scope, due to the `with stdenv.lib;` above.
```suggestion
    license = licenses.lgpl21Plus;
    platforms = platforms.linux;
```
