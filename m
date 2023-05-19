From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Fri, 19 May 2023 08:57:34 +0000
Message-ID: <232679.c1554258884@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1554258884
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ... this PR, which played with the mkIf logic and now it's enabled by default and breaking things.
> 
> If indeed this is the case, we need to find out why `cfg.settings != {}` in Raito's case.

well the default value for settings (checked in the repl):
```
 { devices = { }; folders = { }; options = { limitBandwidthInLan = false; localAnnounceEnabled = true; localAnnouncePort = 21027; maxFolderConcurrency = 0; relaysEnabled = true; urAccepted = 0; }; }
```

so that was changed, also the check got broken with https://github.com/NixOS/nixpkgs/pull/232439/files#diff-fd4c91fd302760b673b3e9b6c8d3474f0ae371005b6be1baff552d0aa7ffe223L613
