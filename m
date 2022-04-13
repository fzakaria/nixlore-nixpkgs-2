From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /home user folder permissions are not correct after nixos-install
Date: Wed, 13 Apr 2022 13:13:50 +0000
Message-ID: <122774.c1098035151@nixpkgs.nixlore.dev>
In-Reply-To: <122774@nixpkgs.nixlore.dev>
References: <122774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122774#issuecomment-1098035151
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you running with a tmpfs root filesystem by any chance? I have observed that while using a tmpfs root filesystem, users can in some situations receive different UIDs between reboots, since nixos keeps track of historical UIDs in `/var/lib/nixos`.

The solution in that case is to either manually specify `users.users.<name>.uid` or to make `/var/lib/nixos` persistent
