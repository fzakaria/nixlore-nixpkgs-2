From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd-dispatcher: add rules option
Date: Tue, 07 Mar 2023 20:30:52 +0000
Message-ID: <218633.rc1128550811@nixpkgs.nixlore.dev>
In-Reply-To: <218633.patch.26e14e57af34@nixpkgs.nixlore.dev>
References: <218633@nixpkgs.nixlore.dev> <218633.patch.26e14e57af34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218633#discussion_r1128550811
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
> @@ -14,14 +17,50 @@ in {
> [...]
> +                List of names of the systemd-networkd operational states which
> +                should trigger the script. See <https://www.freedesktop.org/software/systemd/man/networkctl.html>
> +                for a description of the specific state type.
> +              '';
> +            };
> +            script = mkOption {
> +              type = types.lines;
> +              default = "";

```suggestion
```

I think it's fine to require the script actually being non-empty since I don't see what an empty script would be good for.
