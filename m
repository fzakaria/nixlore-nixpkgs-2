From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rootlesskit: 0.11.1 -> 1.0.0
Date: Sun, 10 Apr 2022 18:56:39 +0000
Message-ID: <164309.rc846827390@nixpkgs.nixlore.dev>
In-Reply-To: <164309.patch.7ee72e55974b@nixpkgs.nixlore.dev>
References: <164309@nixpkgs.nixlore.dev> <164309.patch.7ee72e55974b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164309#discussion_r846827390
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/rootlesskit/default.nix b/pkgs/tools/virtualization/rootlesskit/default.nix
> @@ -1,15 +1,21 @@
> [...]
> +    hash = "sha256-Tml6zTc9l3O8qB+NSKlClWl5lj1rkiDHwI5exxBL83A=";
> +  };
> +
> +  vendorSha256 = "sha256-CpDPa1LAinvXCnVYbn9ZXuEjyHHlDU4bzZ2R+ctoCzQ=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { attrPath = pname; };
> +    tests = nixosTests.docker-rootless;

@ajs124 it’s right here.
