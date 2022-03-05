From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sq: init at 0.15.4
Date: Sat, 05 Mar 2022 21:55:59 +0000
Message-ID: <162835.rc820151831@nixpkgs.nixlore.dev>
In-Reply-To: <162835.rc820150953@nixpkgs.nixlore.dev>
References: <162835@nixpkgs.nixlore.dev> <162835.rc820150953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162835#discussion_r820151831
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sq/default.nix b/pkgs/development/tools/sq/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  vendorSha256 = "sha256-lNpWXKtnzwySzinNPxAKuaLqweWuS6zz8s2W4xXWlqM=";
> +
> +  # Some tests violates sandbox constraints.
> +  doCheck = false;

`sq` seems to expect ability to use network to talk with PostgreSQL or something and it seems to fail. I have not been able to investigate why, plus, tests are quite long (even on a fairly fast machine) as they are comprehensive.
If someone feels comfortable enough to cherry pick the right subset of tests, I think it would be the best solution.
