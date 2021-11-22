From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: add enableAllTerminfo option
Date: Mon, 22 Nov 2021 15:13:42 +0000
Message-ID: <140607.rc754372590@nixpkgs.nixlore.dev>
In-Reply-To: <140607.patch.1eac8d2c54b1@nixpkgs.nixlore.dev>
References: <140607@nixpkgs.nixlore.dev> <140607.patch.1eac8d2c54b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140607#discussion_r754372590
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

```suggestion
  passthru.tests = {
```
wezterm is marked broken on darwin. We shouldn't need to duplicate this. It is fine if it fails for darwin.
