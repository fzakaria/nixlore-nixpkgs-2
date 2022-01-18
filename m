From: "kirinnee" <kirinnee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: JetBrains `remote-dev-server`
Date: Tue, 18 Jan 2022 13:38:02 +0000
Message-ID: <153335.c1015420350@nixpkgs.nixlore.dev>
In-Reply-To: <153335@nixpkgs.nixlore.dev>
References: <153335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153335#issuecomment-1015420350
X-GitHub-Login: kirinnee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would like to add that while it works in `Goland` (`nixpkgs.jetbrains.goland`) with the command: 

```
nix-shell -p jetbrains.goland
"$(dirname $(which goland))/../goland-2021.3.2/bin/remote-dev-server.sh" run .
```

It requires `sudo` to work as there are symlinks in the `.cache` folder which points back to the nix store.

Is there a way to prevent the need from using `sudo`? 

I want to launch a Gateway backend server (mentioned above) within a nix-shell (to inherit environments provided by the shell), which is why I'd prefer not to run in under `sudo`.
