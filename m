From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsNativeComp: nearly half native-compiled eln files for builtin libs are missing
Date: Tue, 26 Apr 2022 18:27:23 +0000
Message-ID: <170426.c1110118339@nixpkgs.nixlore.dev>
In-Reply-To: <170426@nixpkgs.nixlore.dev>
References: <170426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170426#issuecomment-1110118339
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between the two versions is that one is built from the tarball, while the other is built from Git. The tarball includes byte-compiled (`.elc`) files but not native-compiled (`.eln`) files. The build notices the `.elc` files and does not rebuild them, but native-compilation is a side-effect of byte-compilation and so the `.eln` files aren't built either.

(Almost all of the `.eln` files you see for the new version are trampolines, there are only 3 non-trampoline files.)
