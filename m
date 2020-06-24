From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Wed, 24 Jun 2020 18:54:25 +0000
Message-ID: <91213.rc445103443@nixpkgs.nixlore.dev>
In-Reply-To: <91213.rc444834615@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev> <91213.rc444834615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#discussion_r445103443
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -657,6 +657,11 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
>       since Nextcloud doesn't support upgrades across multiple major versions.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The packages perl, rsync and strace where removed from systemPackages. If you need them, install them again with <literal>environment.systemPackages = with pkgs; [ perl rsync strace ];</literal> in your <literal>configuration.nix</literal>.

At least rst (the current most likely candidate) should support that using [roles](https://www.sphinx-doc.org/en/master/usage/restructuredtext/roles.html#role-option):
```rst
      The packages :package:`perl`, :package:`rsync` and :package:`strace` where removed from :option:`systemPackages`. If you need them, install them again with <code>:option:`environment.systemPackages` = with pkgs; [ perl rsync strace ];</code> in your :file:`configuration.nix`.
```
though I am not sure how to make parsed inline literals for the option within `code`.
