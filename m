From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unifi + nixos/gpsd: fix after #133166
Date: Thu, 16 Sep 2021 21:04:13 +0000
Message-ID: <138027.rc710483460@nixpkgs.nixlore.dev>
In-Reply-To: <138027.rc710248867@nixpkgs.nixlore.dev>
References: <138027@nixpkgs.nixlore.dev> <138027.rc710248867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138027#discussion_r710483460
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -116,9 +116,13 @@ in
>  
>      users.users.unifi = {
>        uid = config.ids.uids.unifi;

We can, but we will need a way for users to explicitly specify a user/group. Otherwise, the ownership of its data files would be messed up if `services.unifi.dataDir` is set to anywhere outside of its systemd `StateDirectory`.

But anyways, it's a separate thing and we shouldn't do it in this PR.
