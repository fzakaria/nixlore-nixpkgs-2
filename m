From: "vanbeast" <vanbeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Tue, 23 Mar 2021 06:54:06 +0000
Message-ID: <105195.c804665288@nixpkgs.nixlore.dev>
In-Reply-To: <105195@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#issuecomment-804665288
X-GitHub-Login: vanbeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
`    substituteInPlace src/App.CLI.Linux.Elevated/build.sh --replace '-static -pthread' '-pthread'
`
Regarding the line above. I'm removing -static option because otherwise I have these errors:
...binutils-2.35.1/bin/ld: cannot find -lpthread
...binutils-2.35.1/bin/ld: cannot find -lm
...binutils-2.35.1/bin/ld: cannot find -lpthread
...binutils-2.35.1/bin/ld: cannot find -lc

Do you have an idea how it can be fixed? 
Also, we want packages mono, openvpn and stunnel installed together with eddie-ui. Can we add something to default.nix to ensure this?
