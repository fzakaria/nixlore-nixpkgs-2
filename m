From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bom: init at 0.4.1
Date: Thu, 16 Mar 2023 02:01:00 +0000
Message-ID: <221344.rc1137999230@nixpkgs.nixlore.dev>
In-Reply-To: <221344.rc1137809048@nixpkgs.nixlore.dev>
References: <221344@nixpkgs.nixlore.dev> <221344.rc1137809048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221344#discussion_r1137999230
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/bom/default.nix b/pkgs/tools/admin/bom/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      cd "$out"
> +      git rev-parse HEAD > $out/COMMIT
> +      # '0000-00-00T00:00:00Z'
> +      date -u -d "@$(git log -1 --pretty=%ct)" "+'%Y-%m-%dT%H:%M:%SZ'" > $out/SOURCE_DATE_EPOCH
> +      find "$out" -name .git -print0 | xargs -0 rm -rf
> +    '';
> +  };
> +  vendorSha256 = lib.fakeSha256;

Usually you put this because after one or two iterations Nix will complain about failed hash and return the expected hash.

On other occasions, this value is unneeded-but-required. Then you should set it to null:

```suggestion
  vendorHash = null;
```

Indeed the docs (doc/language-frameworks/go.section.md) explain this special case.
