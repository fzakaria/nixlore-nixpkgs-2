From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: Introduce types.unconditional
Date: Thu, 15 Dec 2022 23:50:00 +0000
Message-ID: <160491.rc1050243897@nixpkgs.nixlore.dev>
In-Reply-To: <160491.patch.c66b032a53d7@nixpkgs.nixlore.dev>
References: <160491@nixpkgs.nixlore.dev> <160491.patch.c66b032a53d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160491#discussion_r1050243897
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -162,6 +165,10 @@ rec {
>    # nixos/doc/manual/development/option-types.xml!
>    types = rec {
>  
> +    unconditional = elemType: elemType // {
> +      conditional = false;

```suggestion
      conditional = false;
      description = "unconditional ${optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType}";
      descriptionClass = "composite";
```

Maybe? Or `lazy`? IDK
