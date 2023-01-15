From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Sun, 15 Jan 2023 15:41:24 +0000
Message-ID: <204303.c1383183129@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1383183129
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, "this function will delegate to normal callPackage when building nonDarwin", but still it is not something well enginneered. This is hacky.

Well, `darwin.apple_sdk.callPackage` would be defined as `callPackageWith [ darwin.apple_sdk.frameworks ]`. It'd just be a handy shorthand to not have to type that out every time because calling a package with darwin frameworks is a very common occurrence.

> How do we know wait the attribute names of the packages are supposed to be

I'm not sure what you mean? The attrs given to the function are the *sets of packages* on whose attrs you can depend in the derivation.

You depend on the individual packages just like before.

> and how does it differ from the current `callPackage` exactly?

It actually doesn't differ much; callPackage is defined in such a manner already. These functions I mentioned mostly already exists actually (under different names), we just need to wire them up.
