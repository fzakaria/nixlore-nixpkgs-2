From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire-media-service Systemd service not working properly
Date: Thu, 11 Nov 2021 23:05:20 +0000
Message-ID: <145556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145556
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm using a pretty stock configuration for PipeWire, and my NixOS is built from a Flake where Nixpkgs is set to `9cad36c40accad65c59368c6b9d27b3d99268e41`. This includes the most recent PipeWire updates from https://github.com/NixOS/nixpkgs/commit/b65f74fd98b06a84a67b66138d31be8419612c09#diff-6c167307e84d42c088d640f1859ad87e6c8cb15c1ce2353361eac78b5351027e

Here's the configuration:

```nix
{
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    media-session = {
      enable = true;
      package = pkgs.pipewire-media-session;
    };
    pulse.enable = true;
  };
  hardware.pulseaudio.enable = false;
}
```

But it seems that the `pipewire-media-service` Systemd service isn't running. I need to run the binary manually to have sound.

```shell
$ systemctl status --user pipewire-media-session
Unit pipewire-media-session.service could not be found.

~/dotfiles on master •
$ ls -lah ~/.config/systemd/user/pipewire-media-session.service
lrwxrwxrwx 1 tifa users 120 Mar 17  2021 /home/tifa/.config/systemd/user/pipewire-media-session.service -> /nix/store/rk1mvrg2xcbnzhxm1wfnwm46i092kas3-pipewire-0.3.23-mediaSession/lib/systemd/user/pipewire-media-session.service

~/dotfiles on master •
$ ls -lah (readlink ~/.config/systemd/user/pipewire-media-session.service)
ls: cannot access '/nix/store/rk1mvrg2xcbnzhxm1wfnwm46i092kas3-pipewire-0.3.23-mediaSession/lib/systemd/user/pipewire-media-session.service': No such file or directory
```

Notice how the file path for the media session isn't valid.

```shell
nix store verify /nix/store/rk1mvrg2xcbnzhxm1wfnwm46i092kas3-pipewire-0.3.23-mediaSession
...
error: path '/nix/store/rk1mvrg2xcbnzhxm1wfnwm46i092kas3-pipewire-0.3.23-mediaSession' is not valid
```

I have no idea what to do at this point.

### Notify maintainers
@jansol 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(tifa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145556
