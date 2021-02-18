From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Thu, 18 Feb 2021 22:21:28 +0000
Message-ID: <107382.rc578785708@nixpkgs.nixlore.dev>
In-Reply-To: <107382.patch.aafaf3ba97c2@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.patch.aafaf3ba97c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r578785708
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/renaming-interfaces.xml b/nixos/doc/manual/configuration/renaming-interfaces.xml
> @@ -0,0 +1,67 @@
> [...]
> +  <programlisting>
> + <link linkend="opt-systemd.network.links">systemd.network.links."10-wan"</link> = {
> +   matchConfig.MACAddress = "52:54:00:12:01:01";
> +   linkConfig.Name = "wa";
> + };
> +  </programlisting>
> +  <para>
> +   Note that links are directly read by udev and will work even if

```suggestion
   Note that links are directly read by udev, not networkd, and will work even if
```
