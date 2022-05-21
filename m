From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeronet-conservancy: init, zeronet: mark as vulnerable
Date: Sat, 21 May 2022 16:53:39 +0000
Message-ID: <173900.rc878728274@nixpkgs.nixlore.dev>
In-Reply-To: <173900.rc878708137@nixpkgs.nixlore.dev>
References: <173900@nixpkgs.nixlore.dev> <173900.rc878708137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173900#discussion_r878728274
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/zeronet/default.nix b/pkgs/applications/networking/p2p/zeronet/default.nix
> @@ -37,5 +37,9 @@ python3Packages.buildPythonApplication rec {
>      homepage = "https://zeronet.io/";
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ fgaz ];
> +    knownVulnerabilities = [ ''
> +      Unmaintained. Probable XSS/code injection vulnerability.
> +      Switching to the maintained zeronet-conservancy package is recommended
> +    '' ];

Good point. I wonder if it's okay to default the `service.zeronet.package` to `null`, so that user has to supply a fork of their choice. The current option of using `zeronet.meta.knownVulnerabilities` is fine too, I guess.
