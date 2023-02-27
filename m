From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `runTest` if a different `specialArgs` is required per node
Date: Mon, 27 Feb 2023 13:05:52 +0000
Message-ID: <218006.c1446292540@nixpkgs.nixlore.dev>
In-Reply-To: <218006@nixpkgs.nixlore.dev>
References: <218006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218006#issuecomment-1446292540
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not convinced we need to invent a new solution to this problem. Looking at the original post using `_module.args` (you could also create your own typed option), how about instead of
```nix
pinnedConfigs.${host.provider_name}.${host.deployment_version}
// {
  boot.loader.grub.device = disk;
}
```

Use `mkIf`:

```nix
{
  fileSystems."/" = lib.mkIf is_this_the_right_host_and_version {
    device = disk;
    fsType = "ext4";
  };
  boot.loader.grub.device = disk;
}
```
