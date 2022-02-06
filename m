From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 06 Feb 2022 16:40:52 +0000
Message-ID: <131891.c1030868777@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-1030868777
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are now two functions:

* `makeDarwinApplication` - this should be called by native Darwin applications to easily create a launcher for them.
* `desktop2DarwinLauncher` - this should be called for packages that have a `.desktop` file and automatically converts the `.desktop` data (including icons) into a DAL.

Update: I've cleaned up the icon handling code.  Turns out my previous assertion that macOS requires icons to be in the `.icns` format was wrong.  Now we copy all icons into the `Resources` folder and `writeDarwinLauncher` will scan that folder and update the plist accordingly.
