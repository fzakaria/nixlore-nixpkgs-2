From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioperl: init at 1.7.8
Date: Tue, 09 Aug 2022 05:50:20 +0000
Message-ID: <185691.rc940922855@nixpkgs.nixlore.dev>
In-Reply-To: <185691.patch.4d51d66e2ef6@nixpkgs.nixlore.dev>
References: <185691@nixpkgs.nixlore.dev> <185691.patch.4d51d66e2ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185691#discussion_r940922855
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1521,6 +1521,27 @@ let
> [...]
> +    };
> +    buildInputs = [ TestMemoryCycle TestWeaken ];
> +    # We add the dependencies manually
> +    propagatedBuildInputs = [DataStag ] ++
> +                            (with perlPackages; [Error Graph HTTPMessage IOString IOStringy IPCRun LWP ListMoreUtils SetScalar TestMost TestRequiresInternet URI XMLDOM XMLLibXML XMLSAX XMLSAXBase XMLSAXWriter XMLTwig XMLWriter YAML
> +                                                ])
> +                            ++ (with perlPackages; [DBFile ModuleBuild TestDeep TestWarn TestException TestDifferences])
> +                            ++ [perlPackages.libxml_perl];

These need listing as one array, e.g.

```
propagatedBuildInputs = [ DataStag Error Graph HTTPMessage ... DBFile ... ];
```

also, `Test::*` module dependencies here should go into `buildInputs`.
