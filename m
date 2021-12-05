From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigbee2mqtt: clean up & update script improvements
Date: Sun, 05 Dec 2021 15:30:08 +0000
Message-ID: <147792.c986250412@nixpkgs.nixlore.dev>
In-Reply-To: <147792@nixpkgs.nixlore.dev>
References: <147792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147792#issuecomment-986250412
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt 
Is the only problem, which prevents us to get to a current version the newly introduced typescript compilation?
If that's the case, we can solve the problem without too much work.
When zigbee2mqtt is started, it first looks for a specific file in the `dist` folder and only continues to run the build script, if the file is not found.
All we have to do is call `npm run build` in the `postInstall` hook.
Since the `typescript` package is part of the dev dependencies, we also have to pass the `--development` flag to node2nix.
I already implemented this here: https://github.com/sweber83/nixpkgs/commit/003b89ea6604e38992843adba03f5e743c66ea2b

What I'm having trouble with, is the update script.

The first problem is, that the `nix eval` subshell, which is used to determine the current package version, errors with this message: "error: '(with import ../../.. {}; zigbee2mqtt.version)' is not a valid URL"
I can get it to work if I pass the flags `--impure --raw --expr`, but I'm not sure if this is the way to go.

The second problem is with the node env.
If I use the node-env from nixpkgs, I get the error "called without required argument 'writeShellScript".
I'm not sure what to do, except use the local node-env.

Do you have any tips on how to handle these issues?
