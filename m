From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam_mount: fix unmounting and add module config options
Date: Mon, 04 Apr 2022 21:53:01 +0000
Message-ID: <167215.c1088049485@nixpkgs.nixlore.dev>
In-Reply-To: <167215@nixpkgs.nixlore.dev>
References: <167215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167215#issuecomment-1088049485
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This line was in the module before:
>
> ```
>            <!-- if activated, requires ofl from hxtools to be present -->
> ```
>
> And i think it only gets added as a dependency when the mount feature is actually enabled, which is not the default? So it might not affect as many users as one might think.

`hxtools` did get added to my closure. the `<ofl>` node isn't conditional. I don't think it was invoked though.

`hxtools` also contains a lot of irrelevant programs so it might be good to look into whether `lsof` and `fuser` can be used instead.
