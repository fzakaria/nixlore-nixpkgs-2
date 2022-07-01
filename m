From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Fri, 01 Jul 2022 17:11:53 +0000
Message-ID: <179522.rc912126629@nixpkgs.nixlore.dev>
In-Reply-To: <179522.rc911875853@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.rc911875853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r912126629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,54 +1,66 @@
> [...]
>    meta = with lib; {
> -    description = "Container runtimes on MacOS with minimal setup";
> +    description = "Container runtimes on MacOS (and Linux) with minimal setup";
>      homepage = "https://github.com/abiosoft/colima";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ aaschmid ];
> +    mainProgram = "colima";
> +    platforms = [ "aarch64-linux" "aarch64-darwin" "x86_64-linux" "x86_64-darwin" ];

and linux + darwin is the default so we can drop it.

> but from other reviews I got the feedback that I should use the above because

thats not really how we do things.

> results in a long list and I don't know if every platform is supported.

I can guarantee you that it isn't but thats okay. We don't want to touch the meta sections of thousands of packages if a new architecture gets great support.

Generally this is mostly about if a package is supported on linux or darwin and x86_64 or aarch64. All the arm variants, m68k, mipsel or s390 don't really matter especially that we don't have hydra support for them.
