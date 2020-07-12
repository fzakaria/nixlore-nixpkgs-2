From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: use udev rules from $lib if present, otherwise $out
Date: Sun, 12 Jul 2020 21:18:46 +0000
Message-ID: <93006.rc453364561@nixpkgs.nixlore.dev>
In-Reply-To: <93006.patch.8b9072ff9f0d@nixpkgs.nixlore.dev>
References: <93006@nixpkgs.nixlore.dev> <93006.patch.8b9072ff9f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93006#discussion_r453364561
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -699,6 +699,12 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
>       There are no functional changes, however this may require updating some configurations to use correct types for all attributes.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     In the case of multiple output derivations, the <link linkend="opt-services.udev.packages">services.udev.packages</link> option
> +     now takes udev rules from <literal>lib</literal>, not <literal>bin</literal>.

```suggestion
     now takes udev rules from the <literal>lib</literal>, <literal>out</literal>, or default output (in that order), not <literal>bin</literal>.
```
