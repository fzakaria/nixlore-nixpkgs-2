From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: provide a pre-made kernel signing key
Date: Fri, 25 Dec 2020 06:56:31 +0000
Message-ID: <107524.c751190538@nixpkgs.nixlore.dev>
In-Reply-To: <107524@nixpkgs.nixlore.dev>
References: <107524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107524#issuecomment-751190538
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your security relies on the kernel build generating a ephemeral key during build, you should enforce its ephermerality rather than assuming it IMO. Perhaps even build your config around `CONFIG_MODULE=n`.  
Also, if you do something custom like that, you're on your own. I can't make sure people's manual configs don't break as an upstream contributor. I can only be expected to make sure Nixpkgs doesn't break.    
Might be worth including in the release notes though.

Almost nothing in pkgs uses the module system, linuxManualConfig is passed an attrset of arguments, i.e. `features`. Most of the kernel config only depends on version and platform with only very few options decided by `features`' attrs. I could add something there but I think that's meant for big upstream features like Xen or grsecurity.
