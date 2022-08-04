From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: replace Net::DBus with busctl
Date: Thu, 04 Aug 2022 22:08:26 +0000
Message-ID: <185067.rc938284297@nixpkgs.nixlore.dev>
In-Reply-To: <185067.rc938120736@nixpkgs.nixlore.dev>
References: <185067@nixpkgs.nixlore.dev> <185067.rc938120736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185067#discussion_r938284297
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -124,12 +125,29 @@
> [...]
> +
>  # Asks the currently running systemd instance via dbus which units are active.
>  # Returns a hash where the key is the name of each unit and the value a hash
>  # of load, state, substate.
>  sub get_active_units {
> -    my $mgr = Net::DBus->system->get_service("org.freedesktop.systemd1")->get_object("/org/freedesktop/systemd1");
> -    my $units = $mgr->ListUnitsByPatterns([], []);
> +    my $units = busctl_call_systemd1_mgr("ListUnitsByPatterns", "asas", 0, 0)->{data}->[0];

`asas` is a signature for the `ListUtilsByPatterns` method indicating two arrays of strings, and we send in two empty arrays (by providing `0`, `0` as arguments) so the call should be the same as in the previous implementation. Since the arguments to the subroutine are just passed on to the busctl executable, I think it was clearer not to abstract them away.

Docs:
- https://dbus.freedesktop.org/doc/dbus-specification.html#type-system
- https://www.freedesktop.org/software/systemd/man/busctl.html#call%20SERVICE%20OBJECT%20INTERFACE%20METHOD%20SIGNATURE%20ARGUMENT

```
$ busctl introspect org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager
NAME                                      TYPE      SIGNATURE        RESULT/VALUE                             FLAGS
[..]
.ListUnitsByPatterns                      method    asas             a(ssssssouso)                            -
[..]
```
