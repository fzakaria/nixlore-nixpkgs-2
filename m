From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Wed, 28 Jan 2026 19:02:20 +0000
Message-ID: <225601.rc2738103978@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc2732767715@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc2732767715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2738103978
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,565 @@
> [...]
> +          PrivateDevices = true;
> +          ProtectKernelTunables = true;
> +          ProtectControlGroups = true;
> +          NoNewPrivileges = true;
> +          MemoryDenyWriteExecute = true;
> +          LockPersonality = true;
> +          SystemCallFilter = "@system-service";
> +          RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";

Relevant commit in the arch package: https://gitlab.archlinux.org/archlinux/packaging/packages/i2pd/-/commit/a8744878f0f0d9dbe97a71cd44876e252d9fa3f8

> Fix yggdrasil transport layer.

```diff
- RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6
+ RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6 AF_NETLINK
```

I2pd uses GetInterfaceAddress function to get local yggdrasil address.

From i2pd sources: https://github.com/PurpleI2P/i2pd/blob/7c8fddc47117a2603a351a13c857be0477c0d5f8/libi2pd/util.cpp#L606

```cpp
  const boost::asio::ip::address GetInterfaceAddress (const std::string & ifname, bool ipv6) {
    ...
    if (!getifaddrs(&addrs)) {
```

Getifaddrs(3) man page

> HISTORY
>        ...
>        getifaddrs() first appeared in glibc 2.3, but before glibc 2.3.3, the implementation supported only IPv4 addresses; IPv6 support was added in glibc 2.3.3.  **Support of address families other than IPv4 is available only on kernels that support netlink.**
