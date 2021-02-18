From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Thu, 18 Feb 2021 22:37:55 +0000
Message-ID: <107382.rc578796607@nixpkgs.nixlore.dev>
In-Reply-To: <107382.rc578785928@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.rc578785928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r578796607
X-GitHub-Login: rnhmjoj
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

It can technically be done since https://github.com/NixOS/nixpkgs/pull/80114, which simply makes configurable what was hardcoded to (!isContainer), but I'm not sure how safe it is on a real system. You probably have to know what you're doing pretty well.
