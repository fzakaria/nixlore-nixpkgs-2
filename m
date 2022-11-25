From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: need ping from inetutils on darwin
Date: Fri, 25 Nov 2022 22:06:12 +0000
Message-ID: <202277.c1327909330@nixpkgs.nixlore.dev>
In-Reply-To: <202277@nixpkgs.nixlore.dev>
References: <202277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202277#issuecomment-1327909330
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure for `msmtp-scripts`
```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/rfiax9m3dkj3hiicf2rw9yb2mlw8cc96-msmtp-scripts-unresholved-1.8.22
source root is msmtp-scripts-unresholved-1.8.22
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
[resholve context] : invoking resholve with PWD=/nix/store/lb9gw3xpjgdx85kr75wgxcn75n13iv3y-msmtp-scripts-1.8.22
[resholve context] RESHOLVE_LORE=/nix/store/7a6896z5881d5652igdya8ccgamn3v1y-more-binlore
[resholve context] RESHOLVE_EXECER=cannot:/nix/store/lb9gw3xpjgdx85kr75wgxcn75n13iv3y-msmtp-scripts-1.8.22/bin/msmtpq
[resholve context] RESHOLVE_INPUTS=/nix/store/lb9gw3xpjgdx85kr75wgxcn75n13iv3y-msmtp-scripts-1.8.22/bin
[resholve context] RESHOLVE_INTERPRETER=/nix/store/49wn01k9yikhjlxc1ym5b6civ29zz3gv-bash-5.1-p16/bin/bash
[resholve context] /nix/store/v2bax5kvfvzcc1lddsdqn0fa1al0zf16-resholve-0.8.1/bin/resholve --overwrite bin/msmtp-queue
Overwrote '/nix/store/lb9gw3xpjgdx85kr75wgxcn75n13iv3y-msmtp-scripts-1.8.22/bin/msmtp-queue'
[resholve context] RESHOLVE_LORE=/nix/store/66zzqry5h6i6qsxq1mbblxvdyfqx8lsa-more-binlore
[resholve context] RESHOLVE_EXECER='cannot:/nix/store/8fzckwvpd2nhsnw4fza2kfw90h3vn1il-msmtp-binaries-1.8.22/bin/msmtp cannot:/nix/store/ywm8r5lkhf7di5y59afpfbmd9ly7lgim-netcat-gnu-0.7.1/bin/nc cannot:/nix/store/px7jn0sr110w7m2wk5iqrpzhd8zhjw9a-inetutils-2.4/bin/ping'
[resholve context] RESHOLVE_FAKE='external:'\''systemd-cat'\'''
[resholve context] RESHOLVE_FIX='$MSMTP:'\''msmtp'\'''
[resholve context] RESHOLVE_INPUTS=/nix/store/8fzckwvpd2nhsnw4fza2kfw90h3vn1il-msmtp-binaries-1.8.22/bin:/nix/store/v8y9sd43ygc27x4808asaymbk5nn4ild-coreutils-9.1/bin:/nix/store/nran2s5ihfjmpvhf832dqz3msr73hbhc-gnugrep-3.7/bin:/nix/store/ywm8r5lkhf7di5y59afpfbmd9ly7lgim-netcat-gnu-0.7.1/bin:/nix/store/3y79k8g2khvjaq68ljds2ff8d32rq7zb-which-2.21/bin:/nix/store/px7jn0sr110w7m2wk5iqrpzhd8zhjw9a-inetutils-2.4/bin
[resholve context] RESHOLVE_INTERPRETER=/nix/store/49wn01k9yikhjlxc1ym5b6civ29zz3gv-bash-5.1-p16/bin/bash
[resholve context] /nix/store/v2bax5kvfvzcc1lddsdqn0fa1al0zf16-resholve-0.8.1/bin/resholve --overwrite bin/msmtpq
      ping -qnc2 -w10 debian.org >/dev/null 2>&1 || return 1
      ^~~~
/nix/store/lb9gw3xpjgdx85kr75wgxcn75n13iv3y-msmtp-scripts-1.8.22/bin/msmtpq:215: There is not yet a good way to resolve 'ping' in Nix builds.

Next steps:
- Your feedback will help clarify the best course of action.
- See the workaround in the issue.

https://github.com/abathur/resholve/issues/29
```
(Also: your instructions in the issue were clear, but you got to the changes before I did!).

For context, I ran this:
```sh
nix build -L 'github:peterhoeg/nixpkgs/msmtp_darwin#msmtp-scripts'
```
Again, I can take a look at this over the weekend and try to get a version that works.
