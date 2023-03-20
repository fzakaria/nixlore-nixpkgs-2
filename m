From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 20 Mar 2023 20:39:22 +0000
Message-ID: <222142.rc1142653770@nixpkgs.nixlore.dev>
In-Reply-To: <222142.patch.72e7178d9d45@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev> <222142.patch.72e7178d9d45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#discussion_r1142653770
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
> @@ -41,7 +41,7 @@
>        \end{document}
>      '';
>    } ''
> -    chktex -v -nall -w1 "$input" 2>&1 | tee "$out"
> +    (chktex -v -nall -w1 "$input" 2>&1 || true) | tee "$out"

Does this make the test succeed, no matter what? What are we really testing here? If there is an expected exit value, we should rather check for that, and document what it means.
