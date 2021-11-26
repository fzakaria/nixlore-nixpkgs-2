From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: add enableAllTerminfo option
Date: Fri, 26 Nov 2021 12:34:30 +0000
Message-ID: <140607.rc757465487@nixpkgs.nixlore.dev>
In-Reply-To: <140607.rc754372590@nixpkgs.nixlore.dev>
References: <140607@nixpkgs.nixlore.dev> <140607.rc754372590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140607#discussion_r757465487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -97,6 +98,10 @@ rustPlatform.buildRustPackage rec {
>      ln -s $out/bin/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$OUT_APP"
>    '';
>  
> +  passthru.tests = lib.optionalAttrs stdenv.isLinux {

I don' think we filter out tests anywhere else like this and darwin can't run them in general anyway.
