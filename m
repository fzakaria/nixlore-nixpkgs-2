From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-verify-helper: init at 5.6.0
Date: Sat, 03 Dec 2022 08:07:15 +0000
Message-ID: <157294.rc1038747344@nixpkgs.nixlore.dev>
In-Reply-To: <157294.patch.86102dfe36af@nixpkgs.nixlore.dev>
References: <157294@nixpkgs.nixlore.dev> <157294.patch.86102dfe36af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157294#discussion_r1038747344
X-GitHub-Login: urandom2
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

did you mean?
```suggestion
    substituteInPlace onlinejudge_verify/main.py --subst-var-by git ${git}/bin/git
```
