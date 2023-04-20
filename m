From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installed-tests: allow excluding tests
Date: Thu, 20 Apr 2023 16:39:34 +0000
Message-ID: <227281.rc1172847772@nixpkgs.nixlore.dev>
In-Reply-To: <227281.patch.00cddb32a2a1@nixpkgs.nixlore.dev>
References: <227281@nixpkgs.nixlore.dev> <227281.patch.00cddb32a2a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227281#discussion_r1172847772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
> @@ -48,7 +50,15 @@ let
> [...]
> -            environment.systemPackages = with pkgs; [ gnome-desktop-testing ];
> +            environment.systemPackages = [
> +              (pkgs.writeShellScriptBin "nixos-installed-tests-runner" ''
> +                runner() {
> +                  ${pkgs.gnome-desktop-testing}/bin/gnome-desktop-testing-runner ${escapeShellArgs testRunnerFlags} -d '${tested.installedTests}/share' "$@"
> +                }
> +
> +                runner ${optionalString (excludeTestRegex != null) "$(runner --list | cut -d ' ' -f 1 | grep -v ${escapeShellArg excludeTestRegex})"}

I may try to add `--exclude` flag [upstream](https://gitlab.gnome.org/GNOME/gnome-desktop-testing) when I have some bandwidth. I recently [did the same](https://github.com/mesonbuild/meson/pull/11502) for Meson. **Edit:** opened https://gitlab.gnome.org/GNOME/gnome-desktop-testing/-/merge_requests/18
