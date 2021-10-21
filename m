From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Thu, 21 Oct 2021 03:09:02 +0000
Message-ID: <142371.rc733286371@nixpkgs.nixlore.dev>
In-Reply-To: <142371.rc733243209@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev> <142371.rc733243209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r733286371
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "sha256-aAu3BrGcz3FyLLlt4f87EeAbmZ3W20p/oSn5syHdvbM=";
> +  };
> +  installPhase = ''
> +    install -Dm755 -t "$out/bin" quickemu quickget macrecovery
> +  '';
> + postInstall = ''
> +    wrapProgram ${lib.makeBinPath [ "qemu" "bash" "coreutils" "jq" "lsb-release" "procps" "python3" "opencore-amr" "mkisofs" "usbutils" "util-linux" "sed" "spicy" "swtpm" "Wget" "xdg-user-dirs" "xrandr" "zsync" ]} --prefix PATH : "${pkgs.qemu}/bin" "${pkgs.bash}/bin" "${pkgs.coreutils}/bin" "${pkgs.jq}/bin" "${pkgs.lsb-release}/bin" "${pkgs.procps}/bin" "${pkgs.python3}/bin" "${pkgs.opencore-amr}/bin" "${pkgs.cdrtools}/bin" "${pkgs.usbutils}/bin" "${pkgs.util-linux}/bin" "${pkgs.spicy}/bin" "${pkgs.spicy}/bin" "${pkgs.swtpm}/bin" "${pkgs.wget}/bin" "${pkgs.xdg-user-dirs}/bin" "${pkgs.zsync}/bin";

Also, I think it should be `wrapProgram $out/bin/quickemu --prefix PATH : "${lib.makeBinPath [ ]}` with the packages.

But since `runHook postInstall` is missing, `wrapProgram` didn't run at all when I tested this PR and was able to start installing a Windows 10 vm. So I think that not all those pkgs needs to be included in the wrap.

quickget does need `wget` though.
