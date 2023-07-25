From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add dependencies
Date: Tue, 25 Jul 2023 17:05:02 +0000
Message-ID: <234318.rc1273850187@nixpkgs.nixlore.dev>
In-Reply-To: <234318.rc1263026398@nixpkgs.nixlore.dev>
References: <234318@nixpkgs.nixlore.dev> <234318.rc1263026398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234318#discussion_r1273850187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
> @@ -1,6 +1,18 @@
> [...]
> +, withColoredStdoutReporter ? false
> +, withXMPPReporter ? false
> +
> +, withOCRFilter ? false
> +, withPdf2textFilter ? false
> +, withHtml2textFilter ? false
> +, withBeautifyFilter ? false
> +, withJqFilter ? false

It makes the package more complex and all variants of those options are not being normally tested. It could totally be the case that combining two of the options does not work and having many conditions around them is also making the package more complex than probably necessary.
