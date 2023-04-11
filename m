From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: using a newer mesa version for drivers crashes DEs under wayland
Date: Tue, 11 Apr 2023 04:42:25 +0000
Message-ID: <223729.c1502680025@nixpkgs.nixlore.dev>
In-Reply-To: <223729@nixpkgs.nixlore.dev>
References: <223729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223729#issuecomment-1502680025
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devmattrick No, there isn't really a workaround, because the issue is that mesa upstream doesn't support mixing different versions anymore. i.e. There *will* be bugs if you try to mix 22 and 23 like this. The only thing you can really do is add an overlay causing *all of nixpkgs* to use 23, which requires you to recompile a ton of stuff.

You might be able to get away with `system.replaceRuntimeDependencies`, but I don't think anyone's tested that.
