From: "D4Delta" <D4Delta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: fix hardware acceleration
Date: Thu, 03 Feb 2022 18:30:13 +0000
Message-ID: <108224.c1029279888@nixpkgs.nixlore.dev>
In-Reply-To: <108224@nixpkgs.nixlore.dev>
References: <108224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108224#issuecomment-1029279888
X-GitHub-Login: D4Delta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't fix NVENC/NVDEC hardware acceleration
To fix it you need 
`DeviceAllow =  [ "char-drm rw" "char-nvidia-frontend rw" "char-nvidia-uvm rw" ];`
and
`RestrictAddressFamilies = [ "AF_UNIX" "AF_NETLINK" "AF_INET" "AF_INET6" ];`
