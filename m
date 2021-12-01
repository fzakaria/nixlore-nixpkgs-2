From: "kciredor" <kciredor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User management: passwordFile does not work as advertised on current stable NixOS
Date: Wed, 01 Dec 2021 09:43:46 +0000
Message-ID: <148044.c983464447@nixpkgs.nixlore.dev>
In-Reply-To: <148044@nixpkgs.nixlore.dev>
References: <148044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148044#issuecomment-983464447
X-GitHub-Login: kciredor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think I've got it now. As the documentation states, passwordFile must contain the full path to the file containing the password hash.

When bootstrapping a new system, everything is mounted into /mnt so I have to deal with the /mnt prefix. Using full path it means something like /mnt/path/to/password.txt.

When rebuilding a running system there is no /mnt prefix so the path would suddenly have to become /path/to/password.txt.

_For that reason I've been using a relative path in configuration.nix which works fine with other stuff like importing files, lib.strings.fileContents and so on. But not with passwordFile._

I'll stick with my workaround for this reason, sourcing the hashedPassword with lib.strings.fileContents allows a relative path input and works with bootstrapping a new system _and_ rebuilding a running system.

Would be a nice improvement if passwordFile could both accept a full path and relative path I think!
