From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: add enableAllTerminfo option
Date: Mon, 22 Nov 2021 18:09:13 +0000
Message-ID: <140607.rc754522750@nixpkgs.nixlore.dev>
In-Reply-To: <140607.rc754372590@nixpkgs.nixlore.dev>
References: <140607@nixpkgs.nixlore.dev> <140607.rc754372590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140607#discussion_r754522750
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -97,6 +98,10 @@ rustPlatform.buildRustPackage rec {
>      ln -s $out/bin/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$OUT_APP"
>    '';
>  
> +  passthru.tests = lib.optionalAttrs stdenv.isLinux {

I am hoping someone will eventually fix it, why would you explicitly want to not filter out a failing test?
