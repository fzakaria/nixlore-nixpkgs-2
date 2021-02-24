From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clips: 6.30 -> 6.31; supersedes and closes #109914
Date: Wed, 24 Feb 2021 23:32:13 +0000
Message-ID: <114132.rc582381469@nixpkgs.nixlore.dev>
In-Reply-To: <114132.patch.1e4883362380@nixpkgs.nixlore.dev>
References: <114132@nixpkgs.nixlore.dev> <114132.patch.1e4883362380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114132#discussion_r582381469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clips/default.nix b/pkgs/development/interpreters/clips/default.nix
> @@ -1,17 +1,19 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/clipsrules/CLIPS/6.30/clips_core_source_630.tar.Z";
> -    sha256 = "1r0m59l3mk9cwzq3nmyr5qxrlkzp3njls4hfv8ml85dmqh7n3ysy";
> +  src = let v = builtins.replaceStrings [ "." ] [ "" ] version;
> +  in fetchurl {
> +    url =
> +      "mirror://sourceforge/clipsrules/CLIPS/${version}/clips_core_source_${v}.tar.gz";
> +    sha256 = "165k0z7dsv04q432sanmw0jxmxwf56cnhsdfw5ffjqxd3lzkjnv6";

```suggestion
  in fetchurl {
    url = "mirror://sourceforge/clipsrules/CLIPS/${version}/clips_core_source_${builtins.replaceStrings [ "." ] [ "" ] version}.tar.gz";
    sha256 = "165k0z7dsv04q432sanmw0jxmxwf56cnhsdfw5ffjqxd3lzkjnv6";
```
