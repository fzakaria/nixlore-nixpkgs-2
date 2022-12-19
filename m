From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia drivers fail to install
Date: Mon, 19 Dec 2022 11:14:59 +0000
Message-ID: <205125.c1357482876@nixpkgs.nixlore.dev>
In-Reply-To: <205125@nixpkgs.nixlore.dev>
References: <205125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205125#issuecomment-1357482876
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just trying to understand: I've read /proc/cmdline contains the kernel parameters provided to the kernel on boot. So this should be the same string I added my acpi=off by pressing e in the boot menu, right? How can this cause issues later on if the system is up and running / while building something? 

Yes, `/proc/cmdline` contains exactly the params you passed to kernel on boot (from your bootloader). The build process of some kernel modules (namely the nvidia ones) would read `/proc/cmdline` (a bad practice!) to gain information about the running system and adjust itself accordingly, for example it could disable building acpi support when seeing `acpi=off`, causing the build to behave indeterministically.

> error: unterminated #ifndef

This is indeed error worthy (it is an error, by definition). Some projects may treat certain types of warning as errors while leaving the rest as is, regarding the logs you've skimmed.
