From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Wed, 11 May 2022 09:54:56 +0000
Message-ID: <172347.rc870106718@nixpkgs.nixlore.dev>
In-Reply-To: <172347.rc869750623@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev> <172347.rc869750623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r870106718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/check-pc-files.sh b/pkgs/development/tools/build-managers/cmake/check-pc-files.sh
> @@ -0,0 +1,13 @@
> +pcfileCheckPhase() {
> +    for file in $(find ''${!outputDev} -iname "*.pc" -print); do
> +      local grepout=$(grep --line-number '}//' $file || true)

I think we should make this stricter if possible to reduce the chance for false positives.
