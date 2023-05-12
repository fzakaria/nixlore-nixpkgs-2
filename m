From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: add systemd configuration
Date: Fri, 12 May 2023 11:25:33 +0000
Message-ID: <231108.c1545593608@nixpkgs.nixlore.dev>
In-Reply-To: <231108@nixpkgs.nixlore.dev>
References: <231108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231108#issuecomment-1545593608
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a commit to fix the existing reference to `nixosTests.gnupg`.  This test actually caught the problem by getting stuck on pinentry, and now passes.

I also got it passing tests without systemd, but I'm worried the lack of socket activation will cause regressions.

For example, SSH_AUTH_SOCK should allow ssh to start gpg-agent with socket activation, but I'm not sure if this actually works in practice.  The test mentions:

```
          # Note: apparently this must be run before using the OpenSSH agent
          # socket for the first time in a tty. It's not needed for `ssh`
          # because there's a hook that calls it automatically (only in NixOS).
          machine.send_chars("gpg-connect-agent updatestartuptty /bye\n")
```
