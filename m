From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add github action to wait for ofborg
Date: Tue, 21 Jul 2020 08:12:35 +0000
Message-ID: <93581.rc457916805@nixpkgs.nixlore.dev>
In-Reply-To: <93581.patch.4f95d1f2597c@nixpkgs.nixlore.dev>
References: <93581@nixpkgs.nixlore.dev> <93581.patch.4f95d1f2597c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93581#discussion_r457916805
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/wait-ofborg.yml b/.github/workflows/wait-ofborg.yml
> @@ -0,0 +1,29 @@
> [...]
> +      run: |
> +        # wait for ~10min
> +        set -x
> +        for i in $(seq 120); do
> +          res=$(curl --silent \
> +            -H "Accept: application/vnd.github.antiope-preview+json" \
> +            -H "Authorization: token ${GITHUB_TOKEN}" \
> +            "https://api.github.com/repos/NixOS/nixpkgs/commits/${GITHUB_SHA}/check-runs" | \

That commit still seems wrong...
