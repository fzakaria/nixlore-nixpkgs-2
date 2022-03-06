From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-acro: init at 0.10.1
Date: Sun, 06 Mar 2022 13:04:33 +0000
Message-ID: <161512.rc820231727@nixpkgs.nixlore.dev>
In-Reply-To: <161512.patch.f27d4c8790e1@nixpkgs.nixlore.dev>
References: <161512@nixpkgs.nixlore.dev> <161512.patch.f27d4c8790e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161512#discussion_r820231727
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-acro/default.nix b/pkgs/tools/misc/pandoc-acro/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +          ];
> +        };
> +      in
> +      runCommand "pandoc-acro-example-doc.pdf" env ''
> +        exampleFile="${pname}-${version}/tests/example.md"
> +        metadataFile="${pname}-${version}/tests/metadata.yaml"
> +        tar --extract "--file=${src}" "$exampleFile" "$metadataFile"
> +        pandoc -F pandoc-acro "$exampleFile" "--metadata-file=$metadataFile" -T pdf -o $out

Maybe output to a plain text format can be grepped as an extra check, but this test is already good.
