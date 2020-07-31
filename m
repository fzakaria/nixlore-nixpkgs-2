From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xinit: startx upstream script creates a buggy X environment and requires patching
Date: Fri, 31 Jul 2020 21:16:24 +0000
Message-ID: <94375.c667360147@nixpkgs.nixlore.dev>
In-Reply-To: <94375@nixpkgs.nixlore.dev>
References: <94375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94375#issuecomment-667360147
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I don't know exactly all the details about dbus, but after doing a diff of my env with startx vs lightdm, DBUS_SESSION_BUS_ADDRESS was the only remarkable difference (aside from no user dbus spawned). The bug report in Xorg and patches in Arch seemed to confirm this. It breaks lots of things.

I'm happy with any other modification, as long as startx becomes less broken in NixOS.

Aside, there are xauth errors due to the lack of a magic cookie file.
