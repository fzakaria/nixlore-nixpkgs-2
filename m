From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sscep: init at 0.10.0
Date: Sun, 20 Feb 2022 17:11:44 +0000
Message-ID: <141630.rc810656542@nixpkgs.nixlore.dev>
In-Reply-To: <141630.patch.7306c75b5112@nixpkgs.nixlore.dev>
References: <141630@nixpkgs.nixlore.dev> <141630.patch.7306c75b5112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141630#discussion_r810656542
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sscep/default.nix b/pkgs/tools/security/sscep/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  preConfigure = "./bootstrap.sh";
> +
> +  meta = with lib; {
> +    description = "Command line client for the SCEP protocol";
> +    homepage = "https://github.com/certnanny/sscep";
> +    license = [ licenses.bsd3 licenses.openssl licenses.vsl10 ];

[From upstream notice](https://github.com/certnanny/sscep/blob/master/COPYING#L2-L25) it looks more like BSD-2.

And I'm not sure we need to list the OpenSSL license here, it's just linked.
I also can't find what part of the code is under the VSL-1.0 license. It's included in the COPYING notice but [their own spec file](https://github.com/certnanny/sscep/blob/master/scripts/sscep.spec#L10) does not mention it.
