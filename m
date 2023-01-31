From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Tue, 31 Jan 2023 14:05:17 +0000
Message-ID: <212712.rc1091978544@nixpkgs.nixlore.dev>
In-Reply-To: <212712.rc1091626056@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.rc1091626056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1091978544
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -1,73 +1,117 @@
> [...]
> +    buildInputs = [
> +      glib
> +      gtk3
> +      libsecret
> +    ];
> +
> +    # Requires /etc/machine-id
> +    doCheck = false;

Thanks! It originally failed with

```
thread 'password::password::tests::test' panicked at 'called `Result::unwrap()` on an `Err` value: Cannot spawn a message bus without a machine-id: Unable to load /nix/store/i4dqcpppyyq5yqcvw95mv5s11yfyy8pf-glib-2.7
4.3/var/lib/dbus/machine-id or /etc/machine-id: Failed to open file “/nix/store/i4dqcpppyyq5yqcvw95mv5s11yfyy8pf-glib-2.74.3/var/lib/dbus/machine-id”: No such file or directory', src/password/unix.rs:70:66
```

but after remedying that as you suggested it failed with

```
thread 'password::password::tests::test_error_no_password' panicked at 'assertion failed: `(left == right)`
  left: `"No password found"`,
 right: `"Cannot autolaunch D-Bus without X11 $DISPLAY"`', src/password/unix.rs:88:23
```

so then setup DBus and turns out `/etc/machine-id` is no longer needed when using dbus-run-session. Now checks are passing—see updates.

Good to know about libredirect for sure!
