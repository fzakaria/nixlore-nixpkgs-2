From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Mon, 12 Aug 2024 23:02:53 +0000
Message-ID: <163583.rc1714456222@nixpkgs.nixlore.dev>
In-Reply-To: <163583.r2234156046@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.r2234156046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1714456222
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix b/pkgs/build-support/haxe/override_haxe_lib_from_hmm.nix
> @@ -0,0 +1,103 @@
> [...]
> +  packages,
> +}:
> +
> +assert lib.xor (hmm_attrset != null) (hmm_file != null);
> +assert lib.xor (hashes_attrset != null) (hashes_file != null);
> +
> +let
> +  hmm = if hmm_attrset != null then hmm_attrset else (builtins.fromJSON (builtins.readFile hmm_file));

```suggestion
  hmm =
    if hmm_attrset != null then
      assert lib.assertMsg (
        hmm_file == null
      ) "If `hmm_attrset` is non-`null`, then `hmm_file` must be set to `null`";
      hmm_attrset
    else
      assert lib.assertMsg (
        hmm_file != null
      ) "If `hmm_attrset` is `null`, then `hmm_file` must point to a JSON file";
      lib.importJSON hmm_file;
```
