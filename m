From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 20 Mar 2023 22:09:37 +0000
Message-ID: <222142.rc1142724196@nixpkgs.nixlore.dev>
In-Reply-To: <222142.rc1142653770@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev> <222142.rc1142653770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#discussion_r1142724196
X-GitHub-Login: apfelkuchen6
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

the test only passes if the grep on the line below also returns 0, i.e. the output of chktex contains the string "One warning printed". This is in my opinion a reasonable interpretation of "chktex does the right thing", but also checking the return code is better.
