From: "miku86" <miku86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Sun, 28 Apr 2024 04:48:04 +0000
Message-ID: <188086.c2081327524@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-2081327524
X-GitHub-Login: miku86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I don't want to invest time into packaging these, `ungoogled-chromium` is just my backup browser so I'm fine with having a couple `fetchurl` calls in my config. Especially since I realized I can use HM's `programs.chromium.extensions` just fine with `ungoogled-chromium` (had misread the HM module code) and don't need any of the custom file generation:
> 
> ```nix
> programs.chromium.extensions = [
>   # uBlock Origin
>   {
>     id = "cjpalhdlnbpafiamejdnhcphjbkeiagm";
>     version = "1.50.0";
>     crxPath = builtins.fetchurl {
>       url = "https://clients2.googleusercontent.com/crx/blobs/Acy1k0bji9dmQ6mf2st7m_vSeFPVme-ZMA2RKhRDCN25JxWdYu9f1PoKp7IAjGGq6IVdaUTLSrGU2ZZLDsNmCISWEMJzbUwe0dCxzeXpE9G12GJtHFSw4ADGUprlFB9UVmwhW9yM9Y1cBWPP3Dcmkak/extension_1_50_0_0.crx";
>       sha256 = "sha256:08hq8blbmqz3kfs0mbhfpy8hkdwp0rvqi7aj8pgln76pmzfrd4q6";
>     };
>   }
> ];
> ```

This `url` gave me a `404`, so I've found a solution for me:

1. Go to https://crxextractor.com/ , paste the url of the desired package, e.g. `https://chromewebstore.google.com/detail/ublock-origin/cjpalhdlnbpafiamejdnhcphjbkeiagm`
2. Open the dev tools network tab and start the download to get the correct crx `url`
3. In the nix config, add a `name` property to the `builtins.fetchurl` set, e.g. I added `name = "chromium-ublockorigin";` above the `url`; this additional `name` field is needed because the current crx `url` includes `&` and nix doesn't like that
