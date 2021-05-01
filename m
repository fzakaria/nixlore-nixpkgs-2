From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.0.30 -> 8.0.33-53.BETA
Date: Sat, 01 May 2021 11:05:04 +0000
Message-ID: <121378.c830613712@nixpkgs.nixlore.dev>
In-Reply-To: <121378@nixpkgs.nixlore.dev>
References: <121378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121378#issuecomment-830613712
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1password itself still works, so yay!

I can't get browser integration to work (maybe I'm missing something that needs doing?), and the keyring helper crashes when run directly (that seems intentional):
```
WARN  2021-05-01T12:32:24.676 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:163] failed to verify parent binary name, aborting
```

It appears the idea is for 1password to start it, but that fails too.
```
WARN  2021-05-01T12:56:04.132 op_executor:invocation_loop(ThreadId(9)) [1P:foundation/op-linux/src/kernel_keyring.rs:684] failed to initialize keyring helper, its functionality will be unavailable: Spawning(Os { code: 2, kind: NotFound, message: "No such file or directory" })
```

Additionally there's some setuid bits for the helper in the install script, but regardless I can't really test it because of the above, and I don't know where to start with any of it - no electron experience here :)

There's also a policy kit file for biometrics support, and while I don't have a working fingerprint reader (thanks Dell), it would probably be nice to include it? I can't actually speak to its need fully.
