From: "alexprivalov" <alexprivalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: 1.0.83 -> 2023.227.93198
Date: Thu, 17 Aug 2023 12:05:06 +0000
Message-ID: <249324.c1682166862@nixpkgs.nixlore.dev>
In-Reply-To: <249324@nixpkgs.nixlore.dev>
References: <249324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249324#issuecomment-1682166862
X-GitHub-Login: alexprivalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes you was right about `unpackCmd`, but twingate is still broken, I just didn't dive into enough to wander why. Now, I found - [this](https://github.com/NixOS/nixpkgs/commit/b0db3b7c11223ac087c5f7e13ea5f1f101f37167) change broke normal start:
![image](https://github.com/NixOS/nixpkgs/assets/1758807/46cb7fd4-985e-4114-bbdd-1d381a9365bd)
Tested on nixos 23.05.

I would like replace it with `preStart = "cp -r --update ${cfg.package}/etc/twingate/. /etc/twingate/";`
Will you include it into this PR or should I ask my colleague(who has push right) to make the change?
