From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: let nautilus show audio/video properties
Date: Fri, 02 Dec 2022 15:00:20 +0000
Message-ID: <198617.c1335374767@nixpkgs.nixlore.dev>
In-Reply-To: <198617@nixpkgs.nixlore.dev>
References: <198617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198617#issuecomment-1335374767
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After too much debugging, I eventually found that on nixos-22.11, pulseaudio.service starts the *unwrapped* binary:

```
$ nix-build -A pulseaudio && grep ExecStart= result/lib/systemd/user/pulseaudio.service 
/nix/store/bvihhgw8bh6cqqlj0d4s8cvmm4mqmzfc-pulseaudio-16.1
ExecStart=/nix/store/bvihhgw8bh6cqqlj0d4s8cvmm4mqmzfc-pulseaudio-16.1/.bin-unwrapped/pulseaudio --daemonize=no --log-target=journal
```

This is a regression compared to nixos-22.05:

```
$ nix-build -A pulseaudio && grep ExecStart= result/lib/systemd/user/pulseaudio.service 
/nix/store/ifbj5iwl3djz3mrfzjfbcw9dvf84fpm6-pulseaudio-15.0
ExecStart=/nix/store/ifbj5iwl3djz3mrfzjfbcw9dvf84fpm6-pulseaudio-15.0/bin/pulseaudio --daemonize=no --log-target=journal
```
