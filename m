From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jackett: 0.18.925 -> 0.19.147
Date: Thu, 28 Oct 2021 16:25:23 +0000
Message-ID: <143400.rc738559304@nixpkgs.nixlore.dev>
In-Reply-To: <143400.rc738550923@nixpkgs.nixlore.dev>
References: <143400@nixpkgs.nixlore.dev> <143400.rc738550923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143400#discussion_r738559304
X-GitHub-Login: flexagoon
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

There are two Linux ARM32 platforms - armv7a and armv7l. How would I do attribute selection for that? Do I just add `rec` and then write `armv7l-linux = armv7a-linux;`?
