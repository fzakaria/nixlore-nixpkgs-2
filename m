From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testVersion: if grep failed then print the output of the command
Date: Sat, 14 May 2022 00:14:13 +0000
Message-ID: <172946.rc872899717@nixpkgs.nixlore.dev>
In-Reply-To: <172946.patch.a23fbeb6e8d5@nixpkgs.nixlore.dev>
References: <172946@nixpkgs.nixlore.dev> <172946.patch.a23fbeb6e8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172946#discussion_r872899717
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -9,8 +9,14 @@
> [...]
> +        else
> +          echo "Version string '${version}' not found!"
> +          echo "The output was:"
> +          echo "$output"
> +          exit 1
> +        fi
>        else
>          echo "$output" >&2 && exit 1

Would be also nice to add error message here, the command can fail without output too.
