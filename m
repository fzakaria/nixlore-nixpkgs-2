From: "NicolasGuilloux" <NicolasGuilloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: JetBrains `remote-dev-server`
Date: Mon, 13 Mar 2023 09:58:49 +0000
Message-ID: <153335.c1465833977@nixpkgs.nixlore.dev>
In-Reply-To: <153335@nixpkgs.nixlore.dev>
References: <153335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153335#issuecomment-1465833977
X-GitHub-Login: NicolasGuilloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello again!

I made a gist with the new phpstorm.patch and my custom overlay. It is basically an updated version of what @joshuachp did, nothing more.
https://gist.github.com/NicolasGuilloux/20ac1cf73b7c84f0076ffe9d2138303e

I can start a remote dev server, but my distant computer always tries to start a new one, with the messy runtime and its downloaded file instead of using the system (and patched) one.  It fails to find a running instance, even if I use the links provided by the CLI.

I'm starting to think that fighting against the fact that Jetbrains downloads its binaries is pointless. They don't even provide a way to use system packages instead of dynamic crappy binaries. And this is where my search led me. I'm thinking that the dynamic patching from a systemd user service is the best way to use the dynamically downloaded IDE.
Yes, I am disappointed :(

**UPDATE**: What a story! I finally made it work!

1. Removed every folders `~/.cache/JetBrains/RemoteDev*` to start it fresh
2. Apply the patch above to prepare the remote-dev-server command
3. Install system-wide the `jetbrains.jdk` package
4. Execute `phpstorm-remote-dev-server registerBackendLocationForGateway`

... And there you go! Now let simply execute a user systemd to execute this command automatically and no more need for dynamic patching or other weird stuff. Cheers guys!
