From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torch: incorrect pybind option used during build
Date: Mon, 21 Aug 2023 18:40:16 +0000
Message-ID: <239215.c1686843352@nixpkgs.nixlore.dev>
In-Reply-To: <239215@nixpkgs.nixlore.dev>
References: <239215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239215#issuecomment-1686843352
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that by having the overlay with

```nix
      pytorchWithCuda = python-prev.pytorchWithCuda.overrideAttrs (oldAttrs: {
        USE_SYSTEM_PYBIND11 = true;
      });
```

The collision issue is gone. Is there any caveats that I should pay attention to before submitting a PR for this?
