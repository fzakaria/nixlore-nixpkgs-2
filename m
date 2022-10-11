From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't allow user paths in `linkFarm`
Date: Tue, 11 Oct 2022 07:39:21 +0000
Message-ID: <172569.c1274228558@nixpkgs.nixlore.dev>
In-Reply-To: <172569@nixpkgs.nixlore.dev>
References: <172569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172569#issuecomment-1274228558
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This works, if that's your question:
>```nix
>let pkgs = import ./. {}; in
>pkgs.linkFarm "test" [
>  { name = "foo"; path = builtins.path { path = ./README.md; }; }
>]
>```

That looks like copying the path to store; I meant
`runCommand "test" {} ''ln -s /etc/resolv.conf "$out"''`
