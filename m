From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: correct location of cache directory
Date: Fri, 29 Jan 2021 01:20:17 +0000
Message-ID: <99579.rc566517118@nixpkgs.nixlore.dev>
In-Reply-To: <99579.patch.3b1de0949789@nixpkgs.nixlore.dev>
References: <99579@nixpkgs.nixlore.dev> <99579.patch.3b1de0949789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99579#discussion_r566517118
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -653,6 +653,11 @@ self: super:
>       The <varname>platform</varname> grouping of these things never meant anything, and was just a historial/implementation artifact that was overdue removal.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     <varname>services.restic</varname> uses now a dedicated cache directory per backup defined in <varname>services.restic.backups</varname>. The old global cache directory <literal>/root/.cache/restic</literal> is now unused and can be removed to free up disk space.

Wording nit:
```suggestion
     <varname>services.restic</varname> now uses a dedicated cache directory for every backup defined in <varname>services.restic.backups</varname>. The old global cache directory, <literal>/root/.cache/restic</literal>, is now unused and can be removed to free up disk space.
```
