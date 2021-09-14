From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: include systemd unit
Date: Tue, 14 Sep 2021 12:14:57 +0000
Message-ID: <137679.rc708205976@nixpkgs.nixlore.dev>
In-Reply-To: <137679.patch.d8da97c3fecb@nixpkgs.nixlore.dev>
References: <137679@nixpkgs.nixlore.dev> <137679.patch.d8da97c3fecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137679#discussion_r708205976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -32,6 +33,12 @@ buildGoModule rec {
> [...]
>    postBuild = ''
>      mv $GOPATH/bin/daemon $GOPATH/bin/opensnitchd
> +    mkdir -p $out/lib/systemd/system
> +    substitute opensnitchd.service $out/lib/systemd/system/opensnitchd.service \
> +      --replace "/usr/local/bin/opensnitchd" "$out/bin/opensnitchd" \
> +      --replace "/etc/opensnitchd/rules" "/var/lib/opensnitch/rules" \
> +      --replace "/bin/mkdir" "${pkgs.coreutils}/bin/mkdir"
> +    sed -i '/\[Service\]/a Environment=PATH=${pkgs.iptables}/bin' $out/lib/systemd/system/opensnitchd.service

```suggestion
      --replace "/bin/mkdir" "${coreutils}/bin/mkdir"
    sed -i '/\[Service\]/a Environment=PATH=${iptables}/bin' $out/lib/systemd/system/opensnitchd.service
```
