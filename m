From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Sun, 02 Apr 2023 19:03:07 +0000
Message-ID: <140669.rc1155360019@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.a76c41e55f02@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.a76c41e55f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r1155360019
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -143,6 +140,15 @@ sub busctl_call_systemd1_mgr {
> [...]
> +    my (@args) = @_;
> +    return call_systemd_dbus_api("systemd1", @args);
> +}
> +
> +# Replacement for Net::DBus that calls busctl of the current systemd, parses
> +# it's json output and returns the response using only core modules to reduce
> +# dependencies on perlPackages in baseSystem
> +

shouldn't this comment be above `busctl_call_systemd1_mgr`?
