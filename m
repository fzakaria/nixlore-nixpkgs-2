From: "andrioli" <andrioli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails when targeting aarch64 from x86 machines
Date: Tue, 13 May 2025 20:04:10 +0000
Message-ID: <177873.c2877808038@nixpkgs.nixlore.dev>
In-Reply-To: <177873@nixpkgs.nixlore.dev>
References: <177873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177873#issuecomment-2877808038
X-GitHub-Login: andrioli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the same issue here, in my case i'm trying to switch the configuration of NixOS on  a `x86_64-linux` machine by running `nixos-rebuild` from a `aarch64-linux` machine.

As workaround i'm running the following command:

```
  nixos-rebuild switch \
    --fast \
    --flake .#target \
    --use-remote-sudo \
    --build-host myuser@target \
    --target-host myuser@target
```

Note that I need to include the `--fast` flag!
