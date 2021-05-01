From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce: does not explicitly require a gvfs package
Date: Sat, 01 May 2021 14:24:05 +0000
Message-ID: <121046.rc624517286@nixpkgs.nixlore.dev>
In-Reply-To: <121046.patch.a6119065449e@nixpkgs.nixlore.dev>
References: <121046@nixpkgs.nixlore.dev> <121046.patch.a6119065449e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121046#discussion_r624517286
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -978,6 +978,24 @@ environment.systemPackages = [
> [...]
> +     and it can be configured with the specific package that provides
> +     GVfs. Until now Xfce4 was setting it to use a lighter version of
> +     GVfs (without support for samba). To avoid conflicts with other
> +     desktop environments this setting has been dropped. Users that
> +     still want it should add the following to their system
> +     configuration:
> +     <programlisting>
> +       <xref linkend="opt-services.gvfs.enable" /> = pkgs.gvfs.override { samba = null; };

hum enable is a boolean option. Are you mixing with services.gvfs.package ?
