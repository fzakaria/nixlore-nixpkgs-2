From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 19:30:26 +0000
Message-ID: <257229.rc1336307331@nixpkgs.nixlore.dev>
In-Reply-To: <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev> <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#discussion_r1336307331
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1527,6 +1517,7 @@ showPhaseFooter() {
>      local startTime="$2"
>      local endTime="$3"
>      local delta=$(( endTime - startTime ))
> +    echo "finished phase: $phase"

If we're adding a print like this always then it makes sense to add the `completed in` to it. The reason I limited it to >30 is because i wanted to avoid the extra line
