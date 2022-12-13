From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.8.2 -> 2022.11.1, add tests and additional platforms
Date: Tue, 13 Dec 2022 22:54:09 +0000
Message-ID: <189787.rc1047832306@nixpkgs.nixlore.dev>
In-Reply-To: <189787.patch.91ccc070208d@nixpkgs.nixlore.dev>
References: <189787@nixpkgs.nixlore.dev> <189787.patch.91ccc070208d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189787#discussion_r1047832306
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflared/tests.nix b/pkgs/applications/networking/cloudflared/tests.nix
> @@ -0,0 +1,44 @@
> [...]
> +    set -e
> +    cloudflared update 2>&1 | tee output.txt
> +    if ! grep "cloudflared was installed by nixpkgs" output.txt
> +    then
> +      echo "cloudflared's output didn't contain the package manager name"
> +      exit 1
> +    fi
> +    mkdir $out

touch $out is also often used for this, but presumably either is fine
