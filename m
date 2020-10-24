From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corectrl: init at 1.1.1
Date: Sat, 24 Oct 2020 21:39:24 +0000
Message-ID: <100536.rc511517128@nixpkgs.nixlore.dev>
In-Reply-To: <100536.rc505107136@nixpkgs.nixlore.dev>
References: <100536@nixpkgs.nixlore.dev> <100536.rc505107136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100536#discussion_r511517128
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/corectrl/default.nix b/pkgs/applications/misc/corectrl/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    '';
> +    licenses = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +  };
> +}
> +# TODO: remind upstream that libdrm is not detected at configure time
> +# TODO: add vulkaninfo and glxinfo to $PATH
> +# TODO: http://ix.io/2AKo

I gave a quick try and it seems that corectrl attempts to launch a helper on start (this is the dbus action you see).
Eavesdropping on the system bus (dbus-monitor --system), I've seen the following output:
`"The name org.corectrl.helper was not provided by any .service files"`.

Indeed there is no such service on my current system, but the result contains a definition in `results/corectrl/share/dbus-1/system-services/org.corectrl.helper.service`.

~Not sure how to make dbus aware of this, but that's probably the missing part.~
Edit: I learnt that [dbus are automatically registered](https://github.com/NixOS/nixpkgs/blob/95d26c9a9f2a102e25cf318a648de44537f42e09/nixos/modules/services/system/dbus.nix#L93) for packages in config. Adding corectrl to `environment.systemPackages` did the trick.

Last issue left is is to launch the helper without running the whole thing as root.
