From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Thu, 21 Oct 2021 00:52:09 +0000
Message-ID: <142371.rc733243754@nixpkgs.nixlore.dev>
In-Reply-To: <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev> <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r733243754
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "sha256-aAu3BrGcz3FyLLlt4f87EeAbmZ3W20p/oSn5syHdvbM=";
> +  };
> +  installPhase = ''
> +    install -Dm755 -t "$out/bin" quickemu quickget macrecovery
> +  '';
> + postInstall = ''
> +    wrapProgram ${lib.makeBinPath [ "qemu" "bash" "coreutils" "jq" "lsb-release" "procps" "python3" "opencore-amr" "mkisofs" "usbutils" "util-linux" "sed" "spicy" "swtpm" "Wget" "xdg-user-dirs" "xrandr" "zsync" ]} --prefix PATH : "${pkgs.qemu}/bin" "${pkgs.bash}/bin" "${pkgs.coreutils}/bin" "${pkgs.jq}/bin" "${pkgs.lsb-release}/bin" "${pkgs.procps}/bin" "${pkgs.python3}/bin" "${pkgs.opencore-amr}/bin" "${pkgs.cdrtools}/bin" "${pkgs.usbutils}/bin" "${pkgs.util-linux}/bin" "${pkgs.spicy}/bin" "${pkgs.spicy}/bin" "${pkgs.swtpm}/bin" "${pkgs.wget}/bin" "${pkgs.xdg-user-dirs}/bin" "${pkgs.zsync}/bin";
> +

```suggestion
```
There's an unnecessary empty line.
