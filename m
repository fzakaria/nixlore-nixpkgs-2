From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyjwt: revert approach to conditionally disable test in override; home-assistant: fix build
Date: Mon, 10 May 2021 15:40:02 +0000
Message-ID: <122461.rc629467332@nixpkgs.nixlore.dev>
In-Reply-To: <122461.patch.d515fcf049c0@nixpkgs.nixlore.dev>
References: <122461@nixpkgs.nixlore.dev> <122461.patch.d515fcf049c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122461#discussion_r629467332
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
> @@ -31,7 +31,7 @@ buildPythonPackage rec {
>  
>    disabledTests = lib.optionals (lib.versionOlder version "2.0") [

How is this supposed to work? The expression will always be eval'ed against the hardcoded `version` further up the the file. Overrides will not replace this and also not magically change the way `version` is bound (e.g. via `rec`).

Example on why this doesn't work:

Lets say you have a function: 
```
a: rec {
  version = "some-version";
  something = if version == "123" then "foo" else version;
}
```

The result will always be `{ version = "some-version"; something = foo"; }`.

If you could `overrideAttrs (_: { version = "123"; })` on the above it would desugar to something like this:

```
rec {
  version = "some-version";
  something = if version == "123" then "foo" else version;
} // {
  version = "123";
}
```

Which equals `{ version = "123"; something = "some-version"; }`.
