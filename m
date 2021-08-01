From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnschef: init at 0.4
Date: Sun, 01 Aug 2021 16:37:55 +0000
Message-ID: <131092.rc680535648@nixpkgs.nixlore.dev>
In-Reply-To: <131092.rc676055233@nixpkgs.nixlore.dev>
References: <131092@nixpkgs.nixlore.dev> <131092.rc676055233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131092#discussion_r680535648
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2541,6 +2541,10 @@ in
>  
>    dgen-sdl = callPackage ../misc/emulators/dgen-sdl { };
>  
> +  dnschef = callPackage ../tools/networking/dnschef {
> +    inherit (python3Packages) buildPythonApplication dnslib;

    I don't understand.  dnslib is a python package already in top-level/python-packages.nix.  
    Do you prefer I not 'inherit' dnslib, or do you actually want dnslib moved to all-packages.nix?

    If the former, I could copy the style of visidata and obtain dnslib from python3Packages like this:
     dnschef = (newScope python3Packages) ../tools/networking/dnschef { };
