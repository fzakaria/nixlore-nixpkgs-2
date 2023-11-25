From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Sat, 25 Nov 2023 17:57:46 +0000
Message-ID: <181145.rc1405188143@nixpkgs.nixlore.dev>
In-Reply-To: <181145.patch.36cdbc2ce36c@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev> <181145.patch.36cdbc2ce36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#discussion_r1405188143
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  configureFlags = [
> +    "--with-distro=nixos"
> +    "--disable-doc"
> +    "--sysconfdir=${placeholder "out"}/etc"
> +    "--with-systemd-unit-dir=${placeholder "out"}/share/systemd"
> +  ];
> +}

```suggestion

  meta = {
    homepage = "https://www.freedesktop.org/software/realmd";
    changelog = "https://gitlab.freedesktop.org/realmd/realmd/-/blob/${version}/NEWS";
    description = "DBus service for configuring kerberos and other online identities.";
    license = lib.licenses.lgpl21Only;
    mainProgram = "realm";
    maintainers = with lib.maintainers; [ SohamG ];
    platforms = lib.platforms.linux;
  };
}
```

Don't forget to add meta :)
