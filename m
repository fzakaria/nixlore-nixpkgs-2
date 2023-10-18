From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scd2html: init at 1.0.0
Date: Wed, 18 Oct 2023 13:44:35 +0000
Message-ID: <259582.rc1363911135@nixpkgs.nixlore.dev>
In-Reply-To: <259582.patch.7ee3760c985b@nixpkgs.nixlore.dev>
References: <259582@nixpkgs.nixlore.dev> <259582.patch.7ee3760c985b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259582#discussion_r1363911135
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scd2html/package.nix b/pkgs/by-name/sc/scd2html/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --replace "-static" ""
> +  '';
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +  ];
> +
> +  doCheck = true;

From logs:

```
running tests
check flags: SHELL=/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash PREFIX=/nix/store/a5xry101c2qbsg4z567x40d3kf3hyygv-scd2html-1.0.0 VERBOSE=y check
make: Nothing to be done for 'check'.
```

This check phase is inexpensive, so we could leave it for the sake of future proofing, but it advertises the wrong behaviour. I would appreciate a comment
