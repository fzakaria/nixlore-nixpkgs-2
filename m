From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scaphandre: init at 0.5.0
Date: Sun, 25 Jun 2023 16:34:02 +0000
Message-ID: <238462.rc1241234718@nixpkgs.nixlore.dev>
In-Reply-To: <238462.patch.9656c71cf789@nixpkgs.nixlore.dev>
References: <238462@nixpkgs.nixlore.dev> <238462.patch.9656c71cf789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238462#discussion_r1241234718
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scaphandre/default.nix b/pkgs/servers/scaphandre/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    buildInputs = [ openssl ];
> +
> +    checkPhase = ''
> +      runHook preCheck
> +
> +      # Work around to pass test due to non existing path
> +      # https://github.com/hubblo-org/scaphandre/blob/v0.5.0/src/sensors/powercap_rapl.rs#L29
> +      export SCAPHANDRE_POWERCAP_PATH="/tmp/scaphandre"

use `$TMPDIR` or $(mktemp -d)
