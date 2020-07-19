From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdesu: provide a script in bin and look for daemon first in /run/wrappers/bin
Date: Sun, 19 Jul 2020 19:48:38 +0000
Message-ID: <93306.rc456947825@nixpkgs.nixlore.dev>
In-Reply-To: <93306.rc456943444@nixpkgs.nixlore.dev>
References: <93306@nixpkgs.nixlore.dev> <93306.rc456943444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93306#discussion_r456947825
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kde-cli-tools.nix b/pkgs/desktops/plasma-5/kde-cli-tools.nix
> @@ -11,4 +11,12 @@ mkDerivation {
> [...]
> +  postInstall = ''
> +    cat > $out/bin/kdesu <<EOF
> +    #! /bin/sh -e
> +    export PATH="\''${PATH}:${kinit}/bin"
> +    exec -a "\$0" $out/libexec/kf5/kdesu "\$@"
> +    EOF
> +    chmod +x $out/bin/kdesu
> +  '';

- have `kdesu` in `$PATH`
- avoid an error about `kdeinit5` not found when running outside of plasma
