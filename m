From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Tue, 22 Mar 2022 02:25:05 +0000
Message-ID: <165125.c1074650829@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1074650829
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulseaudio applications don't work without this change on my machine. `pipewire-pulse` outputs the following errors:

```
pipewire-pulse[1413]: execvp error 'pactl': No such file or directory
pipewire-pulse[1413]: failed to create context: No such file or directory
```

The second one seems to be the critical one, and it goes away after adding this to my configuration (which I think is essentially the same as the patch presented here):

```
systemd.user.services.pipewire-pulse.path = [ pkgs.pulseaudio ];
```
