From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Wed, 23 Mar 2022 06:33:44 +0000
Message-ID: <165125.c1075973228@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1075973228
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh, interesting...
```
<hexagon:~>% ls -la /etc/systemd/user/pipewire.service
lrwxrwxrwx 16 root root 93 Jan  1  1970 /etc/systemd/user/pipewire.service -> /nix/store/vyy4xwzbyvxfizwgp25fvkwdhjnq2apn-pipewire-0.3.48/lib/systemd/user/pipewire.service
<hexagon:~>% ls -la /etc/systemd/user/pipewire-pulse.service
lrwxrwxrwx 8 root root 105 Jan  1  1970 /etc/systemd/user/pipewire-pulse.service -> /nix/store/ma73z0g42alqvw3gvhcsqgwn5ig4d4a0-pipewire-0.3.48-pulse/lib/systemd/user/pipewire-pulse.service
<hexagon:~>% ls -la ~/.config/systemd/user/pipewire-pulse.service
lrwxrwxrwx 1 hexular users 105 Oct  4 16:19 /home/hexular/.config/systemd/user/pipewire-pulse.service -> /nix/store/vxlxcn9q5y5lascla1bpgrdd23lbi2x9-pipewire-0.3.36-pulse/lib/systemd/user/pipewire-pulse.service
<hexagon:~>% systemctl --user cat pipewire-pulse | head -n 1
# /home/hexular/.config/systemd/user/pipewire-pulse.service
```
So I do indeed have an old pipewire-pulse service in ~/.config/systemd/user that's being picked up.
However, if I delete the line `systemd.user.services.pipewire-pulse.path = [ pkgs.pulseaudio ];`, then rebuild, then the old pipewire-pulse version is still there, and the audio still breaks.
```
<hexagon:~>% systemctl --user daemon-reload
<hexagon:~>% systemctl --user cat pipewire-pulse | head -n 1
# /home/hexular/.config/systemd/user/pipewire-pulse.service
```
And the PipeWire service is always loaded from the new version of PipeWire regardless.

Edit: Wait, this doesn't make sense... If pipewire-pulse is of version 0.3.36 (released 2021-09-16), then why would it exec `pactl` ([that MR](https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/1161) was merged 2022-02-13)?
