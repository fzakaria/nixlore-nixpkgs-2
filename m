From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maid: init at 0.10
Date: Mon, 27 Nov 2023 17:53:28 +0000
Message-ID: <254337.rc1406537888@nixpkgs.nixlore.dev>
In-Reply-To: <254337.r1751033157@nixpkgs.nixlore.dev>
References: <254337@nixpkgs.nixlore.dev> <254337.r1751033157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254337#discussion_r1406537888
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maid/package.nix b/pkgs/by-name/ma/maid/package.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "maid";
> +  gemdir = ./.;
> +  exes = [ "maid" ];
> +
> +  passthru.updateScript = bundlerUpdateScript "maid";
> +
> +  meta = with lib; {
> +    description = "Be lazy! Let Maid clean up after you, based on rules you define.";

The description needs to conform the [conventions of meta attributes](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes), which states


* `meta.description` must:
  * Be short, just one sentence.
  * Be capitalized.
  * Not start with the package name.
    * More generally, it should not refer to the package name.
  * Not end with a period (or any punctuation for that matter).
  * Provide factual information.
    * Avoid subjective language.

It could be

```suggestion
    description = "Rule-based file mover and cleaner in Ruby";
```

or something similar.
