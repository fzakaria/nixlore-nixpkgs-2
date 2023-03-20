From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib and alsa-plugins: impurities by default
Date: Mon, 20 Mar 2023 15:45:28 +0000
Message-ID: <187308.c1476480212@nixpkgs.nixlore.dev>
In-Reply-To: <187308@nixpkgs.nixlore.dev>
References: <187308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187308#issuecomment-1476480212
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @aske Also affecting espeak-ng on multiple non-NixOS systems (seems to be looking for 1.2.8 while the plugin it needs is in 1.2.7.1):

```console
$ nix shell nixpkgs#nix-info --command nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.1-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs-22.11"`
 - channels(n8henrie): `"nixpkgs-22.11"`
 - nixpkgs: `/home/n8henrie/.nix-defexpr/channels/nixpkgs`
$ nix shell nixpkgs#espeak-ng
$ espeak-ng 'hello there'
ALSA lib dlmisc.c:337:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/qfq0kk60nq51dgn6gprs0459n3v8n1z6-alsa-lib-1.2.8/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
error: No such device or address
$ fd libasound_module_pcm_pulse.so /nix
/nix/store/imjcafj1qka5r30hhq7yl2ibaaqrapkr-alsa-plugins-1.2.7.1/lib/alsa-lib/libasound_module_pcm_pulse.so
$ ALSA_PLUGIN_DIR=/nix/store/imjcafj1qka5r30hhq7yl2ibaaqrapkr-alsa-plugins-1.2.7.1/lib/alsa-lib/ espeak-ng 'hello there'
$ echo $?
0
```
