From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 10 Dec 2022 23:15:46 +0000
Message-ID: <192285.rc1045148007@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1045148007
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/akkoma.nix b/nixos/tests/akkoma.nix
> @@ -0,0 +1,120 @@
> [...]
> +    set -eu -o errtrace -o pipefail
> +
> +    paths=( / /static/{config,styles}.json /pleroma/admin/ )
> +
> +    for path in "''${paths[@]}"; do
> +      ${pkgs.curl}/bin/curl -f -S -s -o /dev/null -w '%{response_code}' \
> +        "https://akkoma.nixos.test$path" \
> +        | grep -F -q 200

Do I understand correctly that the output of curl is supposed to just be "200\n"? If so, consider using `diff - ${pkgs.writeText "foo" "200\n"}` or something equivalent instead.
