From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-workstation 17 does not start under (X)Wayland
Date: Thu, 24 Aug 2023 06:04:52 +0000
Message-ID: <250944.c1691055354@nixpkgs.nixlore.dev>
In-Reply-To: <250944@nixpkgs.nixlore.dev>
References: <250944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250944#issuecomment-1691055354
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce exit with code 1, as of `[AppLoader] Cannot get library dependencies. (4a)`, it's happening because some dependencies still can't be solved and after fallback kicks in vmware workstation opens just fine. 

You should try `strace` with `-F -s 1000` options to provide more verbose output and hook into children processes. 

Also it seems you are using 6.4 kernel, have you applied any overrides to vmware-modules to make it compile with your kernel version?
