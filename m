From: "1553007" <1553007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use hashedPassword with mkpasswd package
Date: Thu, 02 Feb 2023 09:37:18 +0000
Message-ID: <214101.c1413423040@nixpkgs.nixlore.dev>
In-Reply-To: <214101@nixpkgs.nixlore.dev>
References: <214101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214101#issuecomment-1413423040
X-GitHub-Login: 1553007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `builtins.readFile hashedPasswordFile;` line will pass a hashed password with a `\n` character at the end to `hashedPassword` variable. It can be the reason why I cannot access my server. Is there anyway for me to login with this wrong hashed password? I wonder is it safer if we validate the hashed password before append to `/etc/shadow` file.
