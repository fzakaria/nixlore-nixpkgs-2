From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 1.10.0 (resurrected)
Date: Sat, 15 Jan 2022 00:39:37 +0000
Message-ID: <155058.rc785242909@nixpkgs.nixlore.dev>
In-Reply-To: <155058.patch.708625f80a0c@nixpkgs.nixlore.dev>
References: <155058@nixpkgs.nixlore.dev> <155058.patch.708625f80a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155058#discussion_r785242909
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # TODO: Use Nix provide only the source submodules that are needed.
> +    fetchSubmodules = true;
> +    # Remove unicode file names which leads to different checksums on HFS+
> +    # vs. other filesystems because of unicode normalisation.
> +    postFetch = ''
> +      rm -rf $out/winml/test/collateral/models/UnicodePath/
> +    '';
> +  };

would be nice if we could slim this down a bit.... but it would probably require significant upstream effort

```
$ realpath ./result
/nix/store/pygayskn6aap3473n4j0y7ikzl0klf2c-source
$ du -hd0 ./result/
377M	./result/
```
