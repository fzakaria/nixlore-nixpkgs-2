From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 26 Jul 2024 01:04:16 +0000
Message-ID: <234651.c2251763519@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2251763519
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be desirable to add an extra attribute set to configure the behavior of `lib.extendMkDerivation` and `lib.adaptMkDerivation`? This way, we could have `lib.adaptMkDerivation { modify = ...; }` instead of an additional `lib.adaptMkDerivationModified`, and `lib.adaptMkDerivation { }` for the default behavior.

```nix
lib.adaptMkDerivation { modify = ...; } stdenv.mkDerivation (finalAttrs:

{ preferLocalBuild ? true
, allowSubstitute ? false
, impassableArg ? (x: false)
, ...
}@args:

{
  inherit preferLocalBuild allowSubstitute;
  # Some other build process
} // removeAttrs args [ "impassableArg" ])
```
