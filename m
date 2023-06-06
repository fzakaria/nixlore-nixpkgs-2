From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable on 23.05 breaks raid configurations
Date: Tue, 06 Jun 2023 12:12:18 +0000
Message-ID: <236213.c1578648374@nixpkgs.nixlore.dev>
In-Reply-To: <236213@nixpkgs.nixlore.dev>
References: <236213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236213#issuecomment-1578648374
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is because [swraid is disabled by default with systemd initrd](https://github.com/NixOS/nixpkgs/blob/4e6190bec3fac06953919f5e3af5579d178aee5b/nixos/modules/tasks/swraid.nix#L8), but it seems I missed that option when [unhiding the docs](https://github.com/NixOS/nixpkgs/pull/226237).

This is something that's still kind of in-development. We have a PR that addresses the issue [using `system.stateVersion` to](https://github.com/NixOS/nixpkgs/pull/183314/files) determine whether to enable these by default and add their detection to `nixos-generate-config`. That way existing systems don't need any change, and new systems *detect* this when generating `hardware-configuration.nix`.

It's all subject to change at the moment; after all, systemd initrd is still marked as experimental (though it's gotten *pretty* stable for something experimental). But what you can do for now to ensure it works the same as before is add one or both of these two lines depending on if you need mdraid and/or lvm:

```
boot.initrd.services.swraid.enable = true;
boot.initrd.services.lvm.enable = true;
```
