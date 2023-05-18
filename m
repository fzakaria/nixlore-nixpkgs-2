From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system/boot/kexec: enable prepare-kexec at startup
Date: Thu, 18 May 2023 19:22:05 +0000
Message-ID: <232660.r1433317908@nixpkgs.nixlore.dev>
In-Reply-To: <232660@nixpkgs.nixlore.dev>
References: <232660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232660#pullrequestreview-1433317908
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I do not believe this solution is correct for NixOS. This means you only ever `kexec` into the configuration you booted, not the currently default generation. Furthermore, after discussing this for a while with @RaitoBezarius, we determined that systemd is actually doing quite a bit of logic to ensure that `systemctl kexec` exhibits the same behavior as a real reboot with respect to boot entry selection and whatnot, in tandem with `systemd-boot` config files, which precludes our apparently redundant `prepare-kexec.service`.

Sidenote, this means that you can't `systemctl kexec` without first manually starting `prepare-kexec.service` with any other boot loader, because all that logic happens *in your systemctl call*, causing that to exit unsuccessfully before ever switching the system to `kexec.target`.

The issue that lanzaboote has is related but different. In that scenario, `systemctl` failed to load the unusual form of UKI that lanzaboote creates. This also causes the `systemctl` call to fail, similar to the grub scenario. In both cases, if the `systemctl` command *did not fail* and instead ignored the error, then the system would have switched to `kexec.target` and `prepare-kexec.service` would have set things up as necessary.
