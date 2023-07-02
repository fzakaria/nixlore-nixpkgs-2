From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Sun, 02 Jul 2023 20:22:17 +0000
Message-ID: <158025.c1616807870@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1616807870
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a fix for non-NixOS hosts.

You probably need to install a PAM configuration at `/etc/pam.d/swaylock` and setup the `/run/wrappers/bin/unix_chkpwd` suid binary.

One solution for the PAM configuration could be to copy the default configuration from the nixpkgs:
```bash
cp $(nix path-info nixpkgs#swaylock.out)/etc/pam.d/swaylock /etc/pam.d/swaylock
```
Some distributions will mount `/run` with the `nosuid` flag. You should probably simply mount a `tmpfs` at `/run/wrappers` without the `nosuid` option, with eg.:
```bash
echo "tmpfs /run/wrappers tmpfs defaults,nodev,noatime,mode=755 0 0" >> /etc/fstab
```
Then you can create a oneshot systemd unit to create a symlink from the `/sbin/unix_chkpwd` binary to `/run/wrappers/bin`:
```bash
cat <<EOF > /usr/local/lib/systemd/system/install-unix_chkpwd-wrapper.service
[Unit]
After=run-wrappers.mount
Wants=run-wrappers.mount

[Service]
Type=oneshot
ExecStart=/usr/bin/mkdir -p /run/wrappers/bin
ExecStart=/usr/bin/ln -sf /sbin/unix_chkpwd /run/wrappers/bin/unix_chkpwd

[Install]
WantedBy=multi-user.target
EOF
```
