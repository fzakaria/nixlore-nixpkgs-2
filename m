From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install script 'mount: command not found'
Date: Wed, 08 Mar 2023 21:08:08 +0000
Message-ID: <220211.c1460877570@nixpkgs.nixlore.dev>
In-Reply-To: <220211@nixpkgs.nixlore.dev>
References: <220211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220211#issuecomment-1460877570
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. If we're talking about host system executables, I'm not sure resholve is going to be much help.

It'll complain about the missing commands and rewrite them to absolute paths if provided. We'd either have to prebuild for different systems or bring resholve to the system.

If the problem is just weird/inconsistent user paths, and if `mount` and `umount` are in ~normal locations, using `getconf PATH` to discover and set the ~normal system PATH may help?
