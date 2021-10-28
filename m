From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jackett: 0.18.925 -> 0.19.147
Date: Thu, 28 Oct 2021 16:15:12 +0000
Message-ID: <143400.rc738550923@nixpkgs.nixlore.dev>
In-Reply-To: <143400.patch.27a073b2ecec@nixpkgs.nixlore.dev>
References: <143400@nixpkgs.nixlore.dev> <143400.patch.27a073b2ecec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143400#discussion_r738550923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
> @@ -1,30 +1,82 @@
> [...]
> +          url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.macOS.tar.gz";
> +          sha256 = "1489pgp1y77crpnnm5mfwvz81400hm3cnv0fq753wfpmgm9g4d4q";
> +        }
> +    else
> +      fetchurl {
> +        url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxAMDx64.tar.gz";
> +        sha256 = "0dfxnkql7l6dpyqiwd9al8a0nr93s5avb7k7pj0mlq8q38lb8bfk";
> +      };

This is normally done in let in and not via an if else chain but through attribute selection. See https://github.com/NixOS/nixpkgs/blob/f572c2e9acfd98288c45e78051d1f9389bf57263/pkgs/servers/ums/default.nix#L18 for an example. Also we shouldn't default to x86_64-linux but throw instead.
