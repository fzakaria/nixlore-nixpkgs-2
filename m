From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sun, 06 Sep 2020 02:20:22 +0000
Message-ID: <97171.rc484011002@nixpkgs.nixlore.dev>
In-Reply-To: <97171.patch.74b3d66baf2f@nixpkgs.nixlore.dev>
References: <97171@nixpkgs.nixlore.dev> <97171.patch.74b3d66baf2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171#discussion_r484011002
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -1002,7 +1007,11 @@ services.transmission.settings.rpc-bind-address = "0.0.0.0";
> [...]
>       Nginx module <literal>nginxModules.fastcgi-cache-purge</literal> renamed to official name <literal>nginxModules.cache-purge</literal>.
>       Nginx module <literal>nginxModules.ngx_aws_auth</literal> renamed to official name <literal>nginxModules.aws-auth</literal>.
> -      The packages <package>perl</package>, <package>rsync</package> and <package>strace</package> were removed from <option>systemPackages</option>. If you need them, install them again with `<xref linkend="opt-environment.systemPackages"/> = with pkgs; [ perl rsync strace ];` in your <filename>configuration.nix</filename>.
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +      The option <option>defaultPackages</option> was added. It installs the packages <package>rsync</package> and <package>strace</package> for now. They where in <option>requiredPackages</option> before, but are not strictly necessary for a minimal NixOS install. You can set it to an empty list to have a more minimal system. Be aware that some functionality might still have an impure dependency on those packages, so things might break.

```suggestion
      The option <option>defaultPackages</option> was added. It installs the packages <package>rsync</package> and <package>strace</package> for now. They were added unconditionally to <option>systemPackages</option> before, but are not strictly necessary for a minimal NixOS install. You can set it to an empty list to have a more minimal system. Be aware that some functionality might still have an impure dependency on those packages, so things might break.
```
`requiredPackages` is merely a local variable, not a user-facing NixOS option.
