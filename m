From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-verify-helper: init at 5.6.0
Date: Sat, 31 Dec 2022 16:05:23 +0000
Message-ID: <157294.rc1059659577@nixpkgs.nixlore.dev>
In-Reply-To: <157294.rc1038747344@nixpkgs.nixlore.dev>
References: <157294@nixpkgs.nixlore.dev> <157294.rc1038747344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157294#discussion_r1059659577
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/online-judge-verify-helper/default.nix b/pkgs/tools/misc/online-judge-verify-helper/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "verification-helper";
> +    rev = "v${version}";
> +    sha256 = "sha256-sBR9/rf8vpDRbRD8HO2VNmxVckXPmPjUih7ogLRFaW8=";
> +  };
> +
> +  patches = [ ./fix-paths.patch ];
> +  postPatch = ''
> +    substituteInPlace onlinejudge_verify/main.py --subst-var-by git ${git}

@urandom2 
`/bin/git` is appended here:
https://github.com/NixOS/nixpkgs/pull/157294/files#diff-4fcb2c4716deaeefd540e70d71ad27b802daf485c5cd20250f4a808bab1f5673R11-R12
