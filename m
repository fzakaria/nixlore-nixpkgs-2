From: "alex800121" <alex800121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Bitfocus Companion
Date: Mon, 22 Apr 2024 23:54:01 +0000
Message-ID: <232941.c2071140165@nixpkgs.nixlore.dev>
In-Reply-To: <232941@nixpkgs.nixlore.dev>
References: <232941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232941#issuecomment-2071140165
X-GitHub-Login: alex800121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I attempted to package this app, but encountered some problem when vite needs a display server and cannot be run in a nix build sandbox, which is a headless environment.

Turns out the vite I tried to use was different from the vite that is downloaded in the package, so this is a non-issue.

> AFAIK the aur package installs as headless only, so I wouldn't mind if the NixOS one does as well. The only thing that would be nice to have is a module that starts companion via a service and has a config option to define the directory where development companion-modules are. I believe the companionship-pi could serve as reference here.

The companion-pi package downloads the prebuilt binary from the bitfocus website, which works fine in an FHS environment, but it's not an ideal solution. I attempted to follow the build instructions provided in the companion package, which can build the headless version alone, and it builds fine with yarn in an FHS environment. However, the yarn build steps pull in way too many dependencies to work with a pure environment. I guess FOD is the way to go?
