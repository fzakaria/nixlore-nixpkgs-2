From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/misc: replace name with pname&version
Date: Tue, 03 Aug 2021 03:08:57 +0000
Message-ID: <132359.c891482998@nixpkgs.nixlore.dev>
In-Reply-To: <132359@nixpkgs.nixlore.dev>
References: <132359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132359#issuecomment-891482998
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not know how to find out which package causes the most rebuilds, so i did some research and put together this:

```
# check out pull request
gh pr checkout 132359

# get number of changed files from github api, up to 100
[davidak@gaming:~/code/nixpkgs]$ for file in $(curl -H "Accept: application/vnd.github.v3+json" https://api.github.com/repos/NixOS/nixpkgs/pulls/132359/files?per_page=100 | jq -r '.[] | (.filename)'); do echo $file; done | wc -l
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 56576    0 56576    0     0   131k      0 --:--:-- --:--:-- --:--:--  131k
54

# get pname from changed files
[davidak@gaming:~/code/nixpkgs]$ for file in $(curl -H "Accept: application/vnd.github.v3+json" https://api.github.com/repos/NixOS/nixpkgs/pulls/132359/files?per_page=100 | jq -r '.[] | (.filename)'); do grep -Po 'pname = "\K.*(?=";)' $file; done
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 56576    0 56576    0     0  97042      0 --:--:-- --:--:-- --:--:-- 97042
apparix
aws-mturk-clt
bfr
bogofilter
ccze
convmv
dbacl
detox
dmg2img
dvtm
dvtm-unstable
ent
fasd
figlet
fileschanged
git-fire
jdiskreport
kermit
kisslicer
logtop
lrzsz
makebootfat
mysql2pgsql
odroid-xu3-bootloader
pal
pg_top
pk2cmd
proxytunnel
pv
qjoypad
renameutils
riemann-c-client
rkflashtool
rrdtool
sixpair
slsnif
smc
t1utils
timidity
tmpwatch
tmux-cssh
ttf2pt1
ttf-mkfontdir
unclutter
uucp
uudeview
vorbisgain
wv2
xdxf2slob
xflux
xtitle
yubico-piv-tool
yubikey-personalization-gui

# get number of mentions of those packages in nixpkgs
[davidak@gaming:~/code/nixpkgs]$ for file in $(curl -H "Accept: application/vnd.github.v3+json" https://api.github.com/repos/NixOS/nixpkgs/pulls/132359/files?per_page=100 | jq -r '.[] | (.filename)'); do grep -Po 'pname = "\K.*(?=";)' $file | xargs -I {} sh -c 'echo -n "{}: " >/dev/stderr; grep --text "{}" --exclude-dir=.git . -R | wc -l'; done
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 56576  100 56576    0     0   445k      0 --:--:-- --:--:-- --:--:--  445k
apparix: 4
aws-mturk-clt: 3
bfr: 326
bogofilter: 8
ccze: 3
convmv: 3
dbacl: 4
detox: 6
dmg2img: 5
dvtm: 17
dvtm-unstable: 2
ent: 509342
fasd: 19
figlet: 37
fileschanged: 11
git-fire: 5
jdiskreport: 10
kermit: 4
kisslicer: 5
logtop: 5
lrzsz: 11
makebootfat: 3
mysql2pgsql: 3
odroid-xu3-bootloader: 2
pal: 1494
pg_top: 9
pk2cmd: 5
proxytunnel: 4
pv: 10361
qjoypad: 4
renameutils: 10
riemann-c-client: 5
rkflashtool: 6
rrdtool: 30
sixpair: 9
slsnif: 4
smc: 274
t1utils: 12
timidity: 35
tmpwatch: 6
tmux-cssh: 8
ttf2pt1: 18
ttf-mkfontdir: 1
unclutter: 140
uucp: 38
uudeview: 9
vorbisgain: 13
wv2: 167
xdxf2slob: 4
xflux: 16
xtitle: 4
yubico-piv-tool: 4
yubikey-personalization-gui: 12

# now sort them
[davidak@gaming:~/code/nixpkgs]$ cat x | sort -t' ' -k2 -n -r
ent: 509342 (actually 1)
pv: 10361 (5)
pal: 1494 (1)
bfr: 326 (1)
smc: 274 (2)
wv2: 167 (1)
unclutter: 140 (6)
uucp: 38
figlet: 37
timidity: 35
rrdtool: 30
fasd: 19
ttf2pt1: 18
dvtm: 17
xflux: 16
vorbisgain: 13
yubikey-personalization-gui: 12
t1utils: 12
lrzsz: 11
fileschanged: 11
renameutils: 10
jdiskreport: 10
uudeview: 9
sixpair: 9
pg_top: 9
tmux-cssh: 8
bogofilter: 8
tmpwatch: 6
rkflashtool: 6
detox: 6
riemann-c-client: 5
pk2cmd: 5
logtop: 5
kisslicer: 5
git-fire: 5
dmg2img: 5
yubico-piv-tool: 4
xtitle: 4
xdxf2slob: 4
slsnif: 4
qjoypad: 4
proxytunnel: 4
kermit: 4
dbacl: 4
apparix: 4
mysql2pgsql: 3
makebootfat: 3
convmv: 3
ccze: 3
aws-mturk-clt: 3
odroid-xu3-bootloader: 2
dvtm-unstable: 2
ttf-mkfontdir: 1
```

It's not perfect since for example the string 'ent' is included everywhere. In 'gtkClient', 'ancient warfare' and 'Efficient learning'.

When i grep for ' ent ' i only get 2 results which is the package itself.

This method also only tells with packages these packages are a dependency of, but not of with packages those packages are dependencies.

tl;dr this doesn't answer the question

but i used this to find out which packages do get build

`nixpkgs-review pr --skip-package-regex '' 132359`

184 packages updated:
adapta-gtk-theme almanah altair-v4.0.2 apparix appimage-run appimage-run-tests Apple.Music asciidoc-full asciidoc-full asciidoc-full-with-plugins aws-mturk-clt betterdiscord-installer bfr blockbench-electron bogofilter btrbk ccache ccache-links-wrapper- ccze chain-desktop-wallet chrome-gnome-shell chrysalis clevis collectd collectd-data convmv crip dbacl deltachat-electron denemo detox devdocs-desktop disorderfs dmg2img dvtm dvtm-unstable ElectronMail electronplayer elementary-session-settings-unstable ent evolution evolution-ews evolution-with-plugins fancy-motd-unstable fasd-unstable figlet fileschanged flacon flexoptix-app freetube frescobaldi git-fire-unstable gnome-session gnome-shell gnome-shell-extension-EasyScreenCast-unstable gnome-shell-extension-gsconnect gnome-shell-extension-night-theme-switcher gnome-shell-pomodoro gnome-terminal gnome-tweaks ino irccloud jdiskreport jitsi-meet-electron joplin-desktop kcollectd keeweb kermit kisslicer lbry-desktop ledger-live-desktop lens libvmi lilypond lilypond lilypond-with-fonts linuxband logseq logtop losslesscut lrzsz luksmeta lunar-client makebootfat marktext-v0.16.2-binary mathpix-snipping-tool midisheetmusic minetime minicom mma moc molotov mrtg munin MyCrypto mysql2pgsql neo4j-desktop notable ntopng nuclear-v0.6.6 octant-desktop p3x-onenote pal Patchwork pcloud pg_top phosh picocom pk2cmd plexamp pv python3.8-labgrid python3.8-xmodem python3.9-labgrid python3.9-xmodem qemu-xen-host-cpu-only qemu-xen-host-cpu-only qemu-xen-host-cpu-only qemu-xen-host-cpu-only qjoypad qubes-core-vchan-xen radicle-upstream rambox-pro renameutils rep riemann-c-client ripcord rkflashtool rrdtool sanoid sixpair slsnif smc smokeping solfege soulseekqt soundkonverter soundkonverter soundkonverter split2flac spring springlobby standardnotes station stdenv-linux super-productivity surf-display-unstable Sylk syslog-ng syslog-ng-incubator t1utils tang timedoctor timeular timidity tmpwatch tmux-cssh (20151015 → 2015-10-15) todoist-electron trezor-suite ttf-mkfontdir ttf2pt1 tusk-v0.23.0 udiskie unclutter unityhub uucp uudeview via vial vorbisgain wootility wv2 xdxf2slob-unstable xen xen xen xflux xflux-gui xtitle ytmdesktop yubico-piv-tool yubikey-personalization-gui zettlr zulip

and since that evaluates i think there is no issue in the syntax

i'm not sure if my method here is correct or the number ofborg found
