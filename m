From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Fix boot.zfs.forceImportAll
Date: Wed, 11 Nov 2020 03:07:51 +0000
Message-ID: <95751.rc521067912@nixpkgs.nixlore.dev>
In-Reply-To: <95751.patch.e0d51db401a6@nixpkgs.nixlore.dev>
References: <95751@nixpkgs.nixlore.dev> <95751.patch.e0d51db401a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95751#discussion_r521067912
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -59,7 +59,13 @@
> [...]
>     <listitem>
> -    <para />
> +    <para>
> +      <link linkend="opt-boot.zfs.forceImportAll">boot.zfs.forceImportAll</link>
> +      previously did nothing, but has been fixed. However its default has been
> +      changed to <literal>false</literal> to preserve the existing default
> +      behaviour. If you have this explicitly set to <literal>true</literal>,
> +      please note that your non-root pools will now be force imported.

"forcibly imported" might sound a little bit better, but the documentation itself is clear enough and understandable. I had to read a little bit of ZFS documentation to understand why this might even be needed and what safeguards are bypassed by this option, but, well, we all learn something new every day, don't we?
