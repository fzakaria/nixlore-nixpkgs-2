From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document how to leverages packages with extensions.
Date: Tue, 09 Nov 2021 21:49:09 +0000
Message-ID: <145011.rc746072880@nixpkgs.nixlore.dev>
In-Reply-To: <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev> <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011#discussion_r746072880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
> @@ -12,6 +12,31 @@ Unfortunately, Nixpkgs currently lacks a way to query available
> [...]
> +
> +You can use them like this:
> +```nix
> +environment.systemPackages = with pkgs; [
> +  tree
> +  (pass-nodmenu.withExtensions (exts: [
> +    exts.pass-audit
> +    exts.pass-otp

```suggestion
  (pass-nodmenu.withExtensions (ps: with ps; [
    pass-audit
    pass-otp
```
