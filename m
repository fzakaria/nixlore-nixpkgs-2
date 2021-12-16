From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Finally handle wrappers correctly to make them invisible to applications
Date: Thu, 16 Dec 2021 12:26:01 +0000
Message-ID: <150841.c995769591@nixpkgs.nixlore.dev>
In-Reply-To: <150841@nixpkgs.nixlore.dev>
References: <150841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150841#issuecomment-995769591
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora i should have been more clear about that, but you did get the gist: it seems very wrong that running a script plain (`./result/bin/myscript.sh`) vs running it with explicit interpreter (`bash ./result/bin/myscript.sh`) should produce different results. like you say this isn't a problem when "it's a bash script" is am implementation detail, but if the wrapped thing is intended to also be sourced as a library things get messy. currently that would fail loudly, with your proposed solution it could half work. admittedly this isn't a very common case, but it is worth thinking about.

re env: please ignore, that was just a red herring i slipped on.
