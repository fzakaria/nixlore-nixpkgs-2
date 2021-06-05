From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sat, 05 Jun 2021 04:23:48 +0000
Message-ID: <125600.c855180985@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855180985
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Test on x86_64

Works with setting `kernelPatches` and after running manually `mount -t binder binder /dev/binderfs`

> Test on kernel with compatible anbox module (e.g. 5.4)

application-manager starts on 5.4

> Validate how it acts on 5.5+ when the kernel is configured "incorrectly"

On 5.10 without kernel CONFIG_ANDROID options, anbox-application-manager window stays open for a minute, then exits.
```
Jun 05 03:36:54 nixos anbox[1428]: Failed to start as either binder or ashmem kernel drivers are not loaded
Jun 05 03:36:54 nixos dbus-daemon[1111]: [session uid=1000 pid=1111] Activated service 'org.anbox' failed: Process org.anbox exited with status 1
```
