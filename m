From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: error out if enabled component test does not exist
Date: Thu, 08 Apr 2021 00:02:55 +0000
Message-ID: <118703.rc609149815@nixpkgs.nixlore.dev>
In-Reply-To: <118703.patch.b85dd8136e96@nixpkgs.nixlore.dev>
References: <118703@nixpkgs.nixlore.dev> <118703.patch.b85dd8136e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118703#discussion_r609149815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -383,6 +383,14 @@ in with py.pkgs; buildPythonApplication rec {
> [...]
>      mkdir /build/media
> +
> +    # error out when component test directory is missing, otherwise hidden by xdist execution :(
> +    for component in ${lib.concatStringsSep " " (map lib.escapeShellArg componentTests)}; do
> +      test -d "tests/components/$component" || {
> +        >2& echo "ERROR: Tests for component '$component' were enabled, but they do not exist!"
> +        exit 1
> +      }

Why not use ``if ; then ... fi`` here?
