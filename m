From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium coredump on wayland screenshare
Date: Fri, 08 Apr 2022 00:43:31 +0000
Message-ID: <167526.c1092331276@nixpkgs.nixlore.dev>
In-Reply-To: <167526@nixpkgs.nixlore.dev>
References: <167526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167526#issuecomment-1092331276
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chaoflow

> How do I get gdb on the actual executable but keep the env vars of the shell script wrapper?

```sh
cp $(which chromium) ~/chromium-gdb
chmod u+w ~/chromium-gdb
```

Now edit `~/chromium-gdb`, replacing like this:

```diff
-exec "/nix/store...
+gdb --args "/nix/store...
```

Then terminate all chromium instances (to avoid joining existing instances), and run `~/chromium-gdb`.
