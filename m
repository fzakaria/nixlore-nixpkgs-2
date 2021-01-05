From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Tue, 05 Jan 2021 13:06:26 +0000
Message-ID: <100402.rc551919879@nixpkgs.nixlore.dev>
In-Reply-To: <100402.patch.541566b878d5@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.patch.541566b878d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551919879
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -335,6 +335,11 @@ http://some.json-exporter.host:7979/probe?target=https://example.com/some/json/e
>         official documentation</link> of the json_exporter.
>       </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       <xref linkend="opt-services.xserver.videoDrivers" /> no longer uses the <literal>cirrus</literal> and <literal>vesa</literal> device dependent X drivers by default.
> +     </para>
> +   </listitem>

I would make this slightly more complete:

>  `opt-services.xserver.videoDriver` no longer sets deprecated `cirrus` and `vesa` drivers, but now enables both `amdgpu` and `nouveau` drivers by default.

This way, for people that used to put `amdgpu` or `nouveau` in their configuration, they can remove it if they want.
