From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/nixos: Explain better NixOS specific Systemd stuff
Date: Sun, 27 Sep 2020 09:12:14 +0000
Message-ID: <98661.rc495550117@nixpkgs.nixlore.dev>
In-Reply-To: <98661.patch.8716b71ea632@nixpkgs.nixlore.dev>
References: <98661@nixpkgs.nixlore.dev> <98661.patch.8716b71ea632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98661#discussion_r495550117
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/service-mgmt.xml b/nixos/doc/manual/administration/service-mgmt.xml
> @@ -62,11 +69,63 @@ Jan 07 15:55:57 hagbard systemd[1]: Started PostgreSQL Server.
> [...]
> +  <para>
> +   Packages in Nixpkgs sometimes provide Systemd units with them, usually in
> +   e.g <literal>#pkg-out#/lib/systemd/</literal>. Putting such a package in
> +   <literal>environment.systemPackages</literal> doesn't make the service
> +   available to users or the system. Usually system services are defined using
> +   NixOS modules written by the community. These services are defined in Nixpkgs'
> +   <link xlink:href="https://github.com/NixOS/nixpkgs/tree/master/nixos/modules">
> +   <literal>nixos/modules/</literal> directory </link>. We prefer to not rely on

I don't agree with this statement. We generally prefer to *use* the upstream unit, especially when they contains complex settings like for security hardening. This whould just put more burder on the maintainer and reduce security overall.

Also, pulling in an upstream unit doesn't mean we just hand over control of the service: units can be overriden just fine from the declarative systemd configuration. There are [several](https://github.com/NixOS/nixpkgs/search?q=use+upstream+unit&type=commits) NixOS module doing this.i
