From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ups: add options for essential config files
Date: Sun, 10 Dec 2023 23:26:13 +0000
Message-ID: <213006.c1849123446@nixpkgs.nixlore.dev>
In-Reply-To: <213006@nixpkgs.nixlore.dev>
References: <213006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213006#issuecomment-1849123446
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you help me better understand your setup and what you intend for it to do?

Sure, it's the simplest case possible: a single minipc workstation on a dedicated small ups. I just want monitoring and the box to shut down when the UPS is nearing discharge. Logging of power states/transitions and other interesting events is a bonus, but seems to be happening.

I would have expected (naively) that credentials and other similar settings were only relevant for multi-host network setups, and that seems to have been the case for me until now.
 
> If that's your only config and you didn't manually create any config files, then you would have been missing `upsd.conf`, `upsd.users`, and `upsmon.conf`. 

Well! I took a look..

```console
[root@oenone:/etc/nut]# l
total 40K
drwxr-xr-x  2 root root   8 Dec 10 13:35 .
drwxr-xr-x 47 root root 108 Dec 10 13:35 ..
lrwxrwxrwx  1 root root  24 Dec 10 13:35 nut.conf -> /etc/static/nut/nut.conf
lrwxrwxrwx  1 root root  24 Dec 10 13:35 ups.conf -> /etc/static/nut/ups.conf
-rw-r--r--  1 root root   0 Dec 20  2021 upsd.conf
-rwx------  1 root root  74 Dec 21  2021 upsd.users
-r--r--r--  1 root root 16K Dec 21  2021 upsmon.conf
lrwxrwxrwx  1 root root  29 Dec 10 13:35 upssched.conf -> /etc/static/nut/upssched.conf
```

So, 
* I have a `upsd.conf`; it's a 0-byte file.
* I have a `upsmon.conf` that looks like a default file, I can't really tell if anything in here has been changed from wherever it came from.
* I have a `upsd.users` file, with a user and random-string password in. 

I said:

> Something has been missed here.

… but it seems what I missed was that I did have existing config outside nix. My apologies, I have *no recollection whatsoever* of having created this, but seemingly I did.

> Regarding the options: This module exposes options for NUT (Network UPS Tools) services and their config files. You can find information about them in their man pages (`nut.conf(5)`, `upsd(8)`, there are a lot of them).

Yeah. Now that it's managed by nix, I can migrate whatever is in these files, and I guess it's worth investing the time to look at all this config. I can put the credential in agenix and configure a remote client. 

> For example, users must be configured in order to use upsd to query UPS status, and monitors must be configured for upsmon to act on events.

I do think an example like the one at the top of this PR, and a couple of pointers like the paragraph above, would be useful in the documentation of the new options. I'll see what concrete improvements I can suggest when I've figure out the details.
