From: "Astavie" <Astavie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtual devices created in pipewire do not show up as audio inputs in qtwebengine-based browsers
Date: Tue, 25 Oct 2022 12:36:08 +0000
Message-ID: <197728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197728
X-GitHub-Login: Astavie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I found this bug while trying to create a package for [discord-screenaudio](https://github.com/maltejur/discord-screenaudio) (mentioned in #186957), but it seems all qtwebengine-based browsers like Qutebrowser and Falkon have the same issue.

These browsers are able to pick up my microphone just fine, but any virtual devices created via pipewire do not show up. discord-screenaudio creates a virtual source to pipe desktop audio through, which then is meant to be detected as an audio input inside a qtwebengine window linked to discord.com.

Creating virtual devices manually via `pactl` (following [this guide](https://gitlab.freedesktop.org/pipewire/pipewire/-/wikis/Virtual-Devices)) also doesn't work, as they do not show up in Qutebrowser or Falkon. They do show up in Firefox, Chromium, and the native Discord client, however.

### Steps To Reproduce
1. have pipewire running as the audio server
2. create a virtual audio device using `pactl load-module module-null-sink media.class=Audio/Source/Virtual sink_name=my-virtual-source channel_map=front-left,front-right`
3. go to [mictests.com](https://mictests.com/) on Falkon or Qutebrowser and see that `my-virtual-source` does not show up in the input list.

### Expected behavior
`my-virtual-source` does show up in Falkon or Qutebrowser

### Additional context
One final difference I see is within the Helvum program, where I can see how audio devices are connected. When Firefox, Chromium and Discord use my microphone a connection is made in Helvum, but when Qutebrowser, Falkon, or discord-screenaudio do no connection is visible. To me it seems that qtwebengine-based browsers must not be connecting to pipewire or pipewire-pulse at all, but talking to the audio devices directly somehow.

### Notify maintainers
@matthewbauer (qtwebengine)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
> nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/x8mymrkpsmpwyvqssjbwsq851kscf1kw-bash-interactive-5.1-p16-dev
copying path '/nix/store/x8mymrkpsmpwyvqssjbwsq851kscf1kw-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.20221022.3933d8b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197728
