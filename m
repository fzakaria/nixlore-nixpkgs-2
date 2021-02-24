From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gops: init at 0.3.15
Date: Wed, 24 Feb 2021 18:19:48 +0000
Message-ID: <114253.rc582193850@nixpkgs.nixlore.dev>
In-Reply-To: <114253.patch.46098b3f89ed@nixpkgs.nixlore.dev>
References: <114253@nixpkgs.nixlore.dev> <114253.patch.46098b3f89ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114253#discussion_r582193850
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gops/default.nix b/pkgs/development/tools/gops/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "091idnsgbwabmm5s9zhm474fbxvjvpkvwg68snbypfll7wdr3phy";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  # Test are disabled as they perform 'mkdir' in the HOME directory.
> +  doCheck = false;

`preCheck = "export HOME=$(mktemp -d)";` could do the trick to run the tests.
