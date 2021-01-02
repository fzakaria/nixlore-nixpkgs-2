From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Sat, 02 Jan 2021 23:55:45 +0000
Message-ID: <108032.rc550934620@nixpkgs.nixlore.dev>
In-Reply-To: <108032.patch.494ed4d6ee6f@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.patch.494ed4d6ee6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550934620
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -160,6 +160,88 @@ stdenv.mkDerivation {
> [...]
> +      # Systemd does this decision during configure time and uses ifdef's to
> +      # enable specific branches. We can safely ignore (nuke) the libidn "v1"
> +      # libraries.
> +      { name = "libidn2.so.0"; pkg = libidn2; }
> +      { name = "libidn.so.12"; pkg = null; }
> +      { name = "libidn.so.11"; pkg = null; }
> +
> +      # journalctl --grep require libpcre so lets provide it

```suggestion
      # journalctl --grep requires libpcre2 so let's provide it
```
