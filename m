From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Mon, 23 Oct 2023 16:05:45 +0000
Message-ID: <157161.rc1368922734@nixpkgs.nixlore.dev>
In-Reply-To: <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r1368922734
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/coverage-driver.nix b/nixos/tests/nixos-test-driver/coverage-driver.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cat \
> +      <(echo "#!${pythonButItsCoverage}") \
> +      ${driver}/bin/.nixos-test-driver-wrapped \
> +      > $out/bin/.nixos-test-driver-wrapped
> +    sed "s@${driver}@$out@" ${driver}/bin/nixos-test-driver > $out/bin/nixos-test-driver
> +    chmod +x $out/bin/nixos-test-driver
> +    chmod +x $out/bin/.nixos-test-driver-wrapped
> +    # exit 1

Not sure I understand the intent here.
