From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Set datadir so that the path to the DriConf defaults is correct
Date: Thu, 13 Aug 2020 19:47:05 +0000
Message-ID: <89657.c673675948@nixpkgs.nixlore.dev>
In-Reply-To: <89657@nixpkgs.nixlore.dev>
References: <89657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89657#issuecomment-673675948
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I finally had time for another look and decided to go with a more conservative approach. The most conservative approach I could think is installing the files in `shared/` to both `$out` and `$drivers` but that wouldn't be very nice (duplication) and confusing (if one tries to override files in `/run/opengl-driver/share/drirc.d/`). So I went with the 2nd most conservative approach I could think of and I guess this should be fine (fingers crossed). I tested this with Mesa 2.1.5 and used `strace` and `glxinfo` to confirm that `drirc.d/00-mesa-defaults.conf` is now found so this should be good to go if there are no objections. I also verified that at least `sway`, `XWayland`, and `glxgears` are still working.
