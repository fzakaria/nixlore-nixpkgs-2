From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Tue, 10 May 2022 23:24:02 +0000
Message-ID: <172347.rc869750623@nixpkgs.nixlore.dev>
In-Reply-To: <172347@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r869750623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/check-pc-files.sh b/pkgs/development/tools/build-managers/cmake/check-pc-files.sh
> @@ -0,0 +1,13 @@
> +pcfileCheckPhase() {
> +    for file in $(find ''${!outputDev} -iname "*.pc" -print); do
> +      local grepout=$(grep --line-number '}//' $file || true)

Can you add a comment explaining this?

Basically we try to find double slashes which normally are never generated?
