From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkexec crashes when used in FHS environment
Date: Sun, 25 Dec 2022 22:43:57 +0000
Message-ID: <205082.c1364748296@nixpkgs.nixlore.dev>
In-Reply-To: <205082@nixpkgs.nixlore.dev>
References: <205082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205082#issuecomment-1364748296
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it with vscodium-fhs. I never get the polkit prompt, VSCodium says “Failed to save 'test': User did not grant permission.” and the crash you reported gets logged into the journal.

In fact I can reproduce the crash with plain FHS userenv:

```ShellSession
$ nix-build --expr 'let pkgs = import ./. {}; in pkgs.buildFHSUserEnv { name = "test"; }'
/nix/store/w33fpy9labig23rh07j2gsxcfqi0497x-test
$ result/bin/test 
test-chrootenv:jtojnar@theo:~/Projects/nixpkgs$ echo foo | /run/wrappers/bin/pkexec tee /tmp/test
Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())` in NixOS's wrapper.c failed.
Aborted (core dumped)
```

This assertion is triggered:

https://github.com/NixOS/nixpkgs/blob/1e4b811793cda222eef4962b7d2dead7b19b6941/nixos/modules/security/wrappers/wrapper.c#L199
