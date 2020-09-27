From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/nixos: Explain better NixOS specific Systemd stuff
Date: Sun, 27 Sep 2020 12:11:11 +0000
Message-ID: <98661.rc495566545@nixpkgs.nixlore.dev>
In-Reply-To: <98661.rc495550117@nixpkgs.nixlore.dev>
References: <98661@nixpkgs.nixlore.dev> <98661.rc495550117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98661#discussion_r495566545
X-GitHub-Login: doronbehar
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

You are correct. What confused me is that `systemd.packages` enables and starts system service, but not user services on boot. I've documented this after thorough testings.
