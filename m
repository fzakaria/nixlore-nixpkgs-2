From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cc-wrapper: generating compile_commands.json using cc-wrapper
Date: Wed, 12 Oct 2022 22:55:10 +0000
Message-ID: <192694.c1276813993@nixpkgs.nixlore.dev>
In-Reply-To: <192694@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694#issuecomment-1276813993
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just digging around in the `ld-wrapper` and noticed this: https://github.com/NixOS/nixpkgs/blob/21b14e931e55f24cfa776e72e8bb53941d6dc3dd/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L259

which is exactly what I am adding to the `cc-wrapper`. For the `cc-wrapper` it does need to go above the compiler invocation though, because of the execs. Also, i should probably change the name `post-wrapper-hook` to something like `cc-wrapper-hook`.

Does anyone know why the compilers are `exec`d from `cc-wrapper` instead of just being called like for the `ld-wrapper`? I could imagine it is for performance reasons, but I am not sure. If we got rid of the execs, then we could move the hook after the compiler invocation and call it `post-compile-hook` which would be nice and consistent with what happens in `ld-wrapper`
