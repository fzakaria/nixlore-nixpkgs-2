From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Tue, 04 Jul 2023 16:26:03 +0000
Message-ID: <188086.c1620512114@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1620512114
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For integrating in nixpkgs I think the main challenge is where to source the extensions from. Here's the options I thought of, in order of preference:
- fetch the signed crx directly from the project: doesn't seem possible as most projects don't publish the signed extension in their releases. Some do sign the Firefox ones, so maybe they'd be open to signing the Chrome ones.
- fetch the signed crx from Google: requires use of the blob URLs since the main URL redirects to the latest version and thus isn't a permalink like we need for fetchers. So would work only if blob URLs are permalinky enough.
- pack the crx and sign it with a random key like you do with `go-crx3`: should always work, but downsides are each extension needs a custom derivation, the resulting crx has a different ID than the official one, and the signature is pretty useless (and not reproducible) given it's a random key, Not sure the signed crx from Google are much better as IDK how to verify them, didn't find docs on that, and the docs on publishing an extension don't mention signing at all. But at least they won't change with every derivation build.

Personally I don't want to invest time into packaging these, `ungoogled-chromium` is just my backup browser so I'm fine with having a couple `fetchurl` calls in my config.  
Especially since I realized I can use HM's `programs.chromium.extensions` just fine with `ungoogled-chromium` (had misread the HM module code) and don't need any of the custom file generation:
```nix
programs.chromium.extensions = [
  # uBlock Origin
  {
    id = "cjpalhdlnbpafiamejdnhcphjbkeiagm";
    version = "1.50.0";
    crxPath = builtins.fetchurl {
      url = "https://clients2.googleusercontent.com/crx/blobs/Acy1k0bji9dmQ6mf2st7m_vSeFPVme-ZMA2RKhRDCN25JxWdYu9f1PoKp7IAjGGq6IVdaUTLSrGU2ZZLDsNmCISWEMJzbUwe0dCxzeXpE9G12GJtHFSw4ADGUprlFB9UVmwhW9yM9Y1cBWPP3Dcmkak/extension_1_50_0_0.crx";
      sha256 = "sha256:08hq8blbmqz3kfs0mbhfpy8hkdwp0rvqi7aj8pgln76pmzfrd4q6";
    };
  }
];
```

EDIT: see [my comment above](https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1619317049) for getting a `.crx` URL.
