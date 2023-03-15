From: "developer-guy" <developer-guy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bom: init at 0.4.1
Date: Wed, 15 Mar 2023 21:54:53 +0000
Message-ID: <221344.rc1137813784@nixpkgs.nixlore.dev>
In-Reply-To: <221344.rc1137809048@nixpkgs.nixlore.dev>
References: <221344@nixpkgs.nixlore.dev> <221344.rc1137809048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221344#discussion_r1137813784
X-GitHub-Login: developer-guy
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

It didn't worked on my machine so I don't know how to find that value? Can you tell me how can I calculate this sha256 without building a package? 😇
