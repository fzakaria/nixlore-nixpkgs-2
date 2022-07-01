From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Fri, 01 Jul 2022 13:31:11 +0000
Message-ID: <179522.rc911966206@nixpkgs.nixlore.dev>
In-Reply-To: <179522.rc911875853@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.rc911875853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r911966206
X-GitHub-Login: tricktron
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

@Atemu 
Yes, I usually did that but from other reviews I got the feedback that I should use the above because
`platforms.linux ++ platforms.darwin = [ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "m68k-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ]` results in a long list and I don't know if every platform is supported.

Guess it makes more sense to add supported platforms in the future than removing unsupported platforms due to bugs. What do you think? Is there a general consensus?
