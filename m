From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeronet-conservancy: init, zeronet: mark as vulnerable
Date: Sat, 21 May 2022 16:01:49 +0000
Message-ID: <173900.rc878711966@nixpkgs.nixlore.dev>
In-Reply-To: <173900.rc878708137@nixpkgs.nixlore.dev>
References: <173900@nixpkgs.nixlore.dev> <173900.rc878708137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173900#discussion_r878711966
X-GitHub-Login: fgaz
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

but then what should we do with the zeronet module?

* set `package` to `zeronet-conservancy`. feels a bit sneaky, though we'd mention it in the changelog so i guess it could be fine?
* leave it as is, so that users would get an error about a missing package instead of an error about insecurity
* rename the module to `zeronet-conservancy`
