From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Sun, 30 Oct 2022 09:09:29 +0000
Message-ID: <198311.rc1008817677@nixpkgs.nixlore.dev>
In-Reply-To: <198311.rc1008816023@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev> <198311.rc1008816023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#discussion_r1008817677
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -68,15 +68,37 @@ in {
> [...]
> +
> +          [target."${shortTarget}"]
> +          "linker" = "${ccForHost}"
>            "rustflags" = [ "-C", "target-feature=${if stdenv.hostPlatform.isStatic then "+" else "-"}crt-static" ]
> +
> +          [unstable]
> +          host-config = true
> +          target-applies-to-host = true

There is two things here:

- Is the target-applies-to-host _unstable feature_ enabled?
- If yes, this unlocks a new target-applies-to-host _option_

Also see, in the same section:

> Setting -Zhost-config changes the default for target-applies-to-host to false from true.
