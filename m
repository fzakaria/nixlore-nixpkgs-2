From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sun, 28 May 2023 18:21:19 +0000
Message-ID: <234651.c1566220970@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1566220970
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have checked more carefully.

There's a function called `makeOverride` that deprives the input builder of their recursive attributes support, and `buildPythonPackage` and `buildPackageApplication` happens to be `makeOverride`d. While the change keeps the current python packages unchanged, it still doesn't bring the recursive attributes support to `buildPythonModule` and `buildPythonApplication` unless we fix `makeOverridable`.

Updat: fixed, see below.
