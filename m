From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 19 Oct 2023 09:44:22 +0000
Message-ID: <234651.c1770451574@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1770451574
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It came to me that that .override after .overridePythonAttrs is already broken before this PR. @FRidh Is this a known issue?

Ah, I know why. The `override` attribute is added by `makeOverrideae` called by `callPackage`, which is applied after the builder (`stdenv.mkDerivation` or language-specific builders). `.overrideAttrs` works fine after `.override` just because `makeOverrideable` takes special care of `ovelrideAttrs`.

We don't expect `makeOverrideable` to take care of these builder-specific overriding attributes. It would be great  to gradually deprecate these builder-specific overriding attributes, and pass special arguments through `passthru` instead. Hope that these attributes could become an alias to `overrideAttrs` someday.
