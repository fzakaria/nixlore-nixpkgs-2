From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sat, 05 Sep 2020 08:59:46 +0000
Message-ID: <97171.rc483929827@nixpkgs.nixlore.dev>
In-Reply-To: <97171.patch.74b3d66baf2f@nixpkgs.nixlore.dev>
References: <97171@nixpkgs.nixlore.dev> <97171.patch.74b3d66baf2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171#discussion_r483929827
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -1002,7 +1002,16 @@ services.transmission.settings.rpc-bind-address = "0.0.0.0";
> [...]
> +   <listitem>
> +    <para>
> +      The package <package>perl</package> was removed from <option>systemPackages</option>. If you need it, install it again with `<xref linkend="opt-environment.systemPackages"/> = with pkgs; [ perl ];` in your <filename>configuration.nix</filename>.
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +      The option <option>defaultPackages</option> was added. It installs the packages <package>rsync</package> and <package>strace</package> for now. They where before in <option>requiredPackages</option>, but are not needed for a working NixOS install. You can set it to an empty list to have a more minimal system.

```suggestion
      The option <option>defaultPackages</option> was added. It installs the packages <package>rsync</package> and <package>strace</package> for now. They where in <option>requiredPackages</option> before, but are not strictly necessary for a minimal NixOS install. You can set it to an empty list to have a more minimal system. Be aware that some functionality might still have an impure dependency on those packages, so things might break.
```
