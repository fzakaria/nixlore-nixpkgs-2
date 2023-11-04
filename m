From: "crschnick" <crschnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Sat, 04 Nov 2023 16:38:04 +0000
Message-ID: <259855.rc1382427128@nixpkgs.nixlore.dev>
In-Reply-To: <259855.rc1382426833@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.rc1382426833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1382427128
X-GitHub-Login: crschnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    makeShellWrapper "$out/opt/xpipe/app/scripts/xpiped_debug_raw.sh" "$out/opt/xpipe/app/scripts/xpiped_debug.sh" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ fontconfig gtk3 udev ]}"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Your entire server infrastructure at your fingertips";

Where is that even displayed? I thought I could go for a more arbitrary description here. I made the desktop item genericName the more factual description of the package
