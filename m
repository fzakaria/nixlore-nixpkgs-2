From: "truelecter" <truelecter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add dependencies
Date: Tue, 25 Jul 2023 13:53:24 +0000
Message-ID: <234318.rc1273584662@nixpkgs.nixlore.dev>
In-Reply-To: <234318.rc1263026398@nixpkgs.nixlore.dev>
References: <234318@nixpkgs.nixlore.dev> <234318.rc1263026398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234318#discussion_r1273584662
X-GitHub-Login: truelecter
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

What is the point in removing the options?
The difference in size of small and full distributions is almost 2GB. Users may want to enable only required features and `override` with these options seems more friendly then mamually searching for correct package name in nix for `overrideAttrs`
