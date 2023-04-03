From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runc: missing reverse device mapping in /dev
Date: Mon, 03 Apr 2023 15:27:55 +0000
Message-ID: <224217.c1494536560@nixpkgs.nixlore.dev>
In-Reply-To: <224217@nixpkgs.nixlore.dev>
References: <224217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224217#issuecomment-1494536560
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For all device nodes published through `sysfs`, these symlinks are created here: https://github.com/systemd/systemd/blob/09567df7db75824f1b8bf0b5cc721febda03cb56/src/udev/udev-node.c#L484

As far as I can see it isn't possible to create fake devices for udev to manage. I still want to check whether `static_node` udev rules would allow for symlinks.
