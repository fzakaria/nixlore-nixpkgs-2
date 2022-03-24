From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Thu, 24 Mar 2022 10:48:14 +0000
Message-ID: <165540.rc834169200@nixpkgs.nixlore.dev>
In-Reply-To: <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r834169200
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -153,8 +154,74 @@ rec {
> [...]
> +               </listitem>
> +               <listitem>
> +                <para>
> +                 <varname>specialArgs</varname> and its contents: The
> +                 <literal>specialArgs</literal> argument passed to
> +                 <literal>evalModules</literal>.
> +
> +                 For NixOS, this notably includes

```suggestion
                 Whereas option values can generally depend on other option values
                 thanks to laziness, this does not apply to <literal>imports</literal>, which
                 must be computed statically before <literal>config</literal>.
                 
                 For this reason, callers of the module system can provide <literal>specialArgs</literal>
                 which are available during import resolution.
                 
                 For NixOS, <literal>specialArgs</literal> includes
```
