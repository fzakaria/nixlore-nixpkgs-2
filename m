From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin bootstrap tools compilation issue with custom prefix
Date: Thu, 19 Aug 2021 16:42:19 +0000
Message-ID: <131254.c902071983@nixpkgs.nixlore.dev>
In-Reply-To: <131254@nixpkgs.nixlore.dev>
References: <131254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131254#issuecomment-902071983
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, yeah. I tried to reproduce again.

I can't reproduce with /nix/ but I can reproduce it with /opt/facebook/nix/

I wonder if, when ?linking? whatever we compile into the final application, some native libraries don't leave enough "room" for this longer path, and install_name_tool errors out as you see above.

I am not quite clear if we have to add -headerpad_max_install_names to the LDFLAGS somewhere.
It seems like https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/editors/vim/macvim.nix#L120-L122 has a similar approach that they solve like that.

Maybe @lilyball has the understanding that I lack :) (based on the linked comment)
