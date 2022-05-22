From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Add support for building the Zink driver
Date: Sun, 22 May 2022 04:06:25 +0000
Message-ID: <122147.c1133814102@nixpkgs.nixlore.dev>
In-Reply-To: <122147@nixpkgs.nixlore.dev>
References: <122147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122147#issuecomment-1133814102
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this on master. I haven't been able to test this commit for functionality due to some glibc issues (I run NixOS 21.11) but I cherry-picked it onto nixos-21.11 and it works fine if you build `mesa.override { galliumDrivers = [ "zink" "r600" "swrast" ]; }` then use `LIBGL_DRIVERS_PATH=.../result-drivers/lib/dri MESA_LOADER_DRIVER_OVERRIDE=zink`
