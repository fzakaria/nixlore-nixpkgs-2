From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Tue, 15 Dec 2020 13:26:51 +0000
Message-ID: <106638.c745285861@nixpkgs.nixlore.dev>
In-Reply-To: <106638@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#issuecomment-745285861
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it'd be a good idea to replace the regular version with this one.

The broken Wayland support is one issue but anki's binary distribution is as ...*unique* as its build system. Let's put it that way.  
Have a look at bin/ inside the tarball ...yeah. I did try to patchelf around that mess but no, there's a reason this is wrapped in an FHSEnv instead.

In case we do migrate, is there anything that'd make a simple renaming of attributes in `all-packages.nix` non-trivial?
