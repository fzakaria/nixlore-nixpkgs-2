From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 23 Apr 2022 18:27:28 +0000
Message-ID: <169966.rc856979221@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.3e8e52bb91d0@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.3e8e52bb91d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r856979221
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-host.nix b/nixos/modules/virtualisation/vmware-host.nix
> @@ -0,0 +1,191 @@
> [...]
> +    environment.etc."vmware/config".text = ''
> +    ${builtins.readFile "${cfg.package}/etc/vmware/config"}
> +    ${cfg.extraConfig}
> +    '';
> +
> +    environment.etc."vmware/bootstrap".source = "${cfg.package}/etc/vmware/bootstrap";
> +    environment.etc."vmware/icu".source = "${cfg.package}/etc/vmware/icu";
> +    environment.etc."vmware-installer".source = "${cfg.package}/etc/vmware-installer";

I tried to run vmware, but I get the following issue:

```
$ vmware
/nix/store/cck6dbcyxbx2drgvc1a2x5d7hq5g1bbj-vmware-workstation-16.2.3/bin/vmware-modconfig: line 17: /nix/store/cck6dbcyxbx2drgvc1a2x5d7hq5g1bbj-vmware-workstation-16.2.3/etc/vmware-installer/bootstrap: No such file or directory
```

The correct path would be:
```
$ ls /nix/store/cck6dbcyxbx2drgvc1a2x5d7hq5g1bbj-vmware-workstation-16.2.3/etc/vmware/
bootstrap  config     icu/
```

Not sure if this is something that needs to be fixed through these lines
