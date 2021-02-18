From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Thu, 18 Feb 2021 23:29:07 +0000
Message-ID: <107382.rc578819466@nixpkgs.nixlore.dev>
In-Reply-To: <107382.rc578785928@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.rc578785928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r578819466
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/renaming-interfaces.xml b/nixos/doc/manual/configuration/renaming-interfaces.xml
> @@ -0,0 +1,67 @@
> [...]
> + <link linkend="opt-services.udev.initrdRules">services.udev.initrdRules</link> = ''
> +  SUBSYSTEM=="net", ACTION=="add", DRIVERS=="?*", \
> +  ATTR{address}=="52:54:00:12:01:01", KERNEL=="eth*", NAME="wan"
> + '';
> +  </programlisting>
> +
> +  <warning><para>
> +    Unless the initrd has been entirely disabled, the rule must be installed

I'm not even sure if you can rename network interfaces from inside a nixos container. I'd just drop the "Unless …," part - in cases where you manually disable the initrd, one can expect people to take a closer look if initrd udev rules are applied or not ;-)
