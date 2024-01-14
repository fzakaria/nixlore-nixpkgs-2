From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Sun, 14 Jan 2024 14:00:28 +0000
Message-ID: <258680.rc1451739221@nixpkgs.nixlore.dev>
In-Reply-To: <258680.patch.81a3fa04cada@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev> <258680.patch.81a3fa04cada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#discussion_r1451739221
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -268,6 +268,7 @@ in {
>      systemd.services.buildbot-master = {
>        description = "Buildbot Continuous Integration Server.";
>        after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];

I am using buildbot in 4 deployments and I don't see why it needs the online target in the first place.

```suggestion
      after = [ "network.target" ];
      wants = [ "network.target" ];
```

At most it needs the firewall to be in-place.
