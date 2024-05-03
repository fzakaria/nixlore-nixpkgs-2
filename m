From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Fri, 03 May 2024 07:23:49 +0000
Message-ID: <153255.rc1588831028@nixpkgs.nixlore.dev>
In-Reply-To: <153255.r2037535674@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev> <153255.r2037535674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r1588831028
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/fake-background-webcam/default.nix b/pkgs/applications/video/fake-background-webcam/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    ]))
> +  ];
> +
> +  postPatch = ''
> +    export images="$out/share/$pname"
> +    substituteInPlace fake.py \
> +      --replace '"foreground.jpg"' "'$images/foreground.jpg'" \
> +      --replace '"background.jpg"' "'$images/background.jpg'"

```suggestion
      --replace-fail '"foreground.jpg"' "'$images/foreground.jpg'" \
      --replace-fail '"background.jpg"' "'$images/background.jpg'"
```
