From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add programs.smartctl.enable option
Date: Mon, 25 Jul 2022 14:36:16 +0000
Message-ID: <182824.c1194134467@nixpkgs.nixlore.dev>
In-Reply-To: <182824@nixpkgs.nixlore.dev>
References: <182824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182824#issuecomment-1194134467
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any security implications? I had never get a full grasp of what smartctl is capable of.

I'm not sure either, but I definitely wouldn't add non-admin users to the `smartctl` group. Note that by default this module shouldn't allow anyone extra permissions -- that's the idea at least -- you have to specify which users are members of  the `smartctl` group.

I've used this module simply because it is easier to configure than sudoers. (And I think originally I needed it to allow munin monitoring to work -- I don't think it was possible to tell munin to use sudo.)
