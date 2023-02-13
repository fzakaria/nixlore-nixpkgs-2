From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2
Date: Mon, 13 Feb 2023 17:51:40 +0000
Message-ID: <216145.rc1104834522@nixpkgs.nixlore.dev>
In-Reply-To: <216145.rc1104800667@nixpkgs.nixlore.dev>
References: <216145@nixpkgs.nixlore.dev> <216145.rc1104800667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216145#discussion_r1104834522
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/update.sh b/pkgs/development/tools/analysis/ida-free/update.sh
> @@ -0,0 +1,151 @@
> [...]
> +
> +for url in "${urls[@]}"; do
> +    file=$(basename "$url")
> +
> +    # parse platform from $file
> +    # arm_idafree82_mac.app.zip
> +    if echo "$file" | grep -qE '^arm_idafree[0-9]+_mac.app.zip$'; then
> +        platform=armv7a-darwin

my bad, this should be aarch64-darwin (64bit) not armv7a-darwin (32bit)
