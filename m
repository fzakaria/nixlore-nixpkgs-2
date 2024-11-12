From: "proglottis" <proglottis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cardinal: Communication error with the JACK server
Date: Tue, 12 Nov 2024 02:19:01 +0000
Message-ID: <220890.c2469455797@nixpkgs.nixlore.dev>
In-Reply-To: <220890@nixpkgs.nixlore.dev>
References: <220890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220890#issuecomment-2469455797
X-GitHub-Login: proglottis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After [looking at how the reaper package works](https://github.com/NixOS/nixpkgs/blob/9256f7c71a195ebe7a218043d9f93390d49e6884/pkgs/top-level/all-packages.nix#L34047) I realized that instead of trying to use the unwrapped executable you can just replace `libjack2` with `pipewire.jack`. I think this is a bit nicer:
```nix
    (cardinal.override {
      libjack2 = pipewire.jack;
    })
```
