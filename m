From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Tue, 07 Feb 2023 21:30:10 +0000
Message-ID: <215170.rc1099272196@nixpkgs.nixlore.dev>
In-Reply-To: <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1099272196
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/structorizer/default.nix b/pkgs/applications/graphics/structorizer/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    chmod +x makeBigJar
> +    patchShebangs --build makeStructorizer
> +    patchShebangs --build makeBigJar
> +
> +    sed -i '158,171d' makeStructorizer
> +    sed -i '120,122d' makeStructorizer
> +    sed -i 's/.cgt/.egt/g' makeStructorizer
> +    sed -i '117,125d' makeBigJar

instead of all these `sed`s, you should create a proper patch. What you currently do will result in great confusion when a line is added at the beginning of the script and whoever updates this doesn't adjust the line numbers.

Also, why do you exclude the applet from the build?
