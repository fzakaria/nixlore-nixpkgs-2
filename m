From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installed-tests: allow excluding tests
Date: Thu, 20 Apr 2023 16:37:45 +0000
Message-ID: <227281.rc1172846025@nixpkgs.nixlore.dev>
In-Reply-To: <227281.patch.00cddb32a2a1@nixpkgs.nixlore.dev>
References: <227281@nixpkgs.nixlore.dev> <227281.patch.00cddb32a2a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227281#discussion_r1172846025
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
> @@ -48,7 +50,15 @@ let
>                testConfig
>              ] ++ optional withX11 ../common/x11.nix;
>  
> -            environment.systemPackages = with pkgs; [ gnome-desktop-testing ];
> +            environment.systemPackages = [
> +              (pkgs.writeShellScriptBin "nixos-installed-tests-runner" ''
> +                runner() {
> +                  ${pkgs.gnome-desktop-testing}/bin/gnome-desktop-testing-runner ${escapeShellArgs testRunnerFlags} -d '${tested.installedTests}/share' "$@"

When debugging, I typically copy the `machine.succeed` invocation from the script printed on VM startup and then paste it into the REPL, tweaking it as needed. Having this path hidden in a shell package makes it harder to run this in interactive tests.
