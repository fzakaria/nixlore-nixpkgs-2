From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Tue, 24 Oct 2023 22:08:12 +0000
Message-ID: <256601.rc1370866268@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1370866268
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vpp/default.nix b/pkgs/servers/vpp/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +  xdp-tools' = xdp-tools.overrideAttrs (old: rec {
> +    postInstall = ''
> +      # Drop unfortunate references to glibc.dev/include at least from $lib
> +      nuke-refs "$lib"/lib/bpf/*.o
> +    '';
> +  });
> +
> +  intel-ipsec-mb' = intel-ipsec-mb.overrideAttrs (old: rec {

```suggestion
  intel-ipsec-mb' = intel-ipsec-mb.overrideAttrs (old: {
```
