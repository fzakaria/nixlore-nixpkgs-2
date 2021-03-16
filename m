From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop Reboots on high disk usage.
Date: Tue, 16 Mar 2021 11:41:17 +0000
Message-ID: <116484.c800186860@nixpkgs.nixlore.dev>
In-Reply-To: <116484@nixpkgs.nixlore.dev>
References: <116484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116484#issuecomment-800186860
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend you to make a backup to an external disk as soon as possible as I assume that you have a broken disk!

When a disk goes bad the system can start to act in very weird ways. And worst of all, the smart status can say everything's OK. We had such a bad disk on one of our development servers with proxmox installed and it took us quite some time to figure out that one disk went bad. What happened was that at random points our virtual machines started going very slow and after a moment everything locked up completely. The disk was only used for the vms but we weren't able to access the host system some times. We only figured out it was the disk because we found out that the so called "disk wait time" went up like crazy (instead of the absolute maximum of like 400ms it went to multiple seconds).

To answer your questions:
- We didn't get automatic reboots on our server but this is usually caused by some kind of BIOS Watchdog (which we deactivate on our servers for some reason). Automatic reboot is also a small indicator that the power supply could be the problem (more below)
- If my assumption is right and the disk is the problem then I guess there's no way to get the logs onto the disk. What could help is if you send the logs to another device by setting up logstash or something like that.

Another possibility is a bad Power Supply. Power Supply and Disk are typically the first things that break on a device and a bad power supply can cause extremely strange issues. But in my experiences a screen freeze seems not typical for a power supply problem.
