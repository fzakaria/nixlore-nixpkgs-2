From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testVersion: if grep failed then print the output of the command
Date: Sat, 14 May 2022 18:50:53 +0000
Message-ID: <172946.rc873062901@nixpkgs.nixlore.dev>
In-Reply-To: <172946.rc872903265@nixpkgs.nixlore.dev>
References: <172946@nixpkgs.nixlore.dev> <172946.rc872903265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172946#discussion_r873062901
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -9,10 +9,18 @@
> [...]
> +          echo "Version string '${version}' not found!" >&2
> +          echo "The output was:" >&2
> +          echo "$output" >&2
> +          exit 1
> +        fi
>        else
> -        echo "$output" >&2 && exit 1
> +        echo "'${command}' returned a non-zero exit code." >&2

I think you really need to move it out of the bash string demonstrated in the suggested change – the function only escapes single quotes – and even if it escaped double quotes, you still would be relying on implementation details, which is no good.
