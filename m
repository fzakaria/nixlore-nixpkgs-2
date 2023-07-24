From: "AnatolyPopov" <AnatolyPopov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains applications/products installed using JetBrains Toolbox won't start
Date: Mon, 24 Jul 2023 09:44:50 +0000
Message-ID: <240444.c1647575608@nixpkgs.nixlore.dev>
In-Reply-To: <240444@nixpkgs.nixlore.dev>
References: <240444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240444#issuecomment-1647575608
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand the reason is that you are using JetBrains JDK that is downloaded into your home directory. It is not properly patched to see the all the needed system library and interpreter and has default paths in ELF file. That's the reason for file not found. When you start your ide from JB Toolbox it's started via appimage and the appimage environment has all the required paths, so dependencies of jvm are resolvable there. So this appimage env is propagated to ide and because of that it magically works. I was trying to solve this issue for quite long time (before I discovered how to run Toolbox) and all my attempts were unsuccessful.
