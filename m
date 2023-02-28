From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `runTest` if a different `specialArgs` is required per node
Date: Tue, 28 Feb 2023 14:37:55 +0000
Message-ID: <218006.c1448297659@nixpkgs.nixlore.dev>
In-Reply-To: <218006@nixpkgs.nixlore.dev>
References: <218006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218006#issuecomment-1448297659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the element type is significantly different for this variation of `attrsOf`, we're gathering multiple parameters by now.
Consider also restricting which attrNames are valid. We should probably switch to named arguments.
 - https://github.com/NixOS/nixpkgs/issues/193311
 
 Axes of variation
  - support `mkIf` (`attrsOf`) or self-references (`lazyAttrsOf`)
  - restrict which attr names are valid
  - allow the element type to be a function of the attr name or not
 
 The latter two are fun; specifying a type should allow the type to convert the string attrName to a better type, such as `bool` or `int`, using `coercedTo` or something a bit more specialized. We may also consider extending the types to have parsers.
