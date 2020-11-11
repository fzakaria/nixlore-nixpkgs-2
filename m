From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Wed, 11 Nov 2020 23:37:45 +0000
Message-ID: <103506.rc521705260@nixpkgs.nixlore.dev>
In-Reply-To: <103506.patch.ccf5765381f4@nixpkgs.nixlore.dev>
References: <103506@nixpkgs.nixlore.dev> <103506.patch.ccf5765381f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103506#discussion_r521705260
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
> @@ -2111,16 +2111,106 @@ postInstall = ''
> [...]
> +       </varlistentry>
> +       <varlistentry>
> +        <term>
> +         <varname>cmakeFlagsArray</varname>
> +        </term>
> +        <listitem>
> +         <para>
> +          Flag array passed to cmake. <literal>cmakeFlagsArray = [ "-DBUILD_SHARED_LIB=ON" "-DENABLE_LTO=ON" ];</literal>

This should not really be used in Nix since the stringification for bash will destroy any boundaries again. It is used in `preConfigure` when one needs to pass a flag containing whitespace.
