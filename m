From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeDBusConf: fail if xsltproc generates empty files
Date: Mon, 10 Jul 2023 00:02:08 +0000
Message-ID: <242548.rc1257572351@nixpkgs.nixlore.dev>
In-Reply-To: <242548.patch.a6138b750e29@nixpkgs.nixlore.dev>
References: <242548@nixpkgs.nixlore.dev> <242548.patch.a6138b750e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242548#discussion_r1257572351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/make-dbus-conf.nix b/pkgs/development/libraries/dbus/make-dbus-conf.nix
> @@ -42,4 +42,8 @@ runCommand "dbus-1"
>        --stringparam apparmor "$apparmor" \
>        ${./make-session-conf.xsl} ${dbus}/share/dbus-1/session.conf \
>        > $out/session.conf
> +
> +    # check if files are empty or only contain space characters
> +    grep -q '[^[:space:]]' "$out/system.conf" || (echo "\"$out/system.conf\" was generated incorrectly and is empty, try building again." && false)
> +    grep -q '[^[:space:]]' "$out/session.conf" || (echo "\"$out/session.conf\" was generated incorrectly and is empty, try building again." && false)

```suggestion
    grep -q '[^[:space:]]' "$out/system.conf" || (echo "\"$out/system.conf\" was generated incorrectly and is empty, try building again." && exit 1)
    grep -q '[^[:space:]]' "$out/session.conf" || (echo "\"$out/session.conf\" was generated incorrectly and is empty, try building again." && exit 1)
```
