From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testVersion: if grep failed then print the output of the command
Date: Sat, 14 May 2022 00:14:42 +0000
Message-ID: <172946.rc872899822@nixpkgs.nixlore.dev>
In-Reply-To: <172946.patch.a23fbeb6e8d5@nixpkgs.nixlore.dev>
References: <172946@nixpkgs.nixlore.dev> <172946.patch.a23fbeb6e8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172946#discussion_r872899822
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -9,8 +9,14 @@
> [...]
> -        grep -Fw "${version}" - <<< "$output"
> -        touch $out
> +        if grep -Fw "${version}" - <<< "$output"; then
> +          touch $out
> +        else
> +          echo "Version string '${version}' not found!"
> +          echo "The output was:"
> +          echo "$output"

These should go to stderr.
