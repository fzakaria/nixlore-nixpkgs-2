From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-for-linux: 1.3.2 -> 1.3.8
Date: Mon, 04 Sep 2023 23:43:14 +0000
Message-ID: <251137.rc1315232765@nixpkgs.nixlore.dev>
In-Reply-To: <251137.patch.126992bb33f9@nixpkgs.nixlore.dev>
References: <251137@nixpkgs.nixlore.dev> <251137.patch.126992bb33f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251137#discussion_r1315232765
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -91,12 +93,13 @@ stdenv.mkDerivation (finalAttrs: {
>    })];
>  
>    passthru.updateScript = ./update.sh;
> +  passthru.tests.version = testers.testVersion { package = teams-for-linux; };

```suggestion
  passthru.tests.version = testers.testVersion rec {
    package = teams-for-linux;
    command = "HOME=$TMPDIR ${package.meta.mainProgram or package.pname} --version";
  };
```

Okay so it turns out doing `teams-for-linux --version` expects a writable `HOME` set to be able to work and currently it fails

So this diff should do it, and then this PR is good to go. Apologies for the back and forth, but thank you again for working on this!
