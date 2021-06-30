From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Add reasonable memory_backing_dir default for qemu.
Date: Wed, 30 Jun 2021 12:35:00 +0000
Message-ID: <105123.c871364175@nixpkgs.nixlore.dev>
In-Reply-To: <105123@nixpkgs.nixlore.dev>
References: <105123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105123#issuecomment-871364175
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would be wary of changing libvirt defaults since they have been chosen for a reason. Nevertheless the option looks like something most people want so I would move it to the example section of `qemuVerbatimConfig`.

I don't find this default reasonable, because /dev/shm is exactly the right place for creating large backing files for shared memory. /var/lib/libvirt isn't, as this is nearly always going to land on disk.

But maybe I can get upstream to change it. I'll drop this PR, as going for upstream seems like a better use of time. Thank you for the feedback, Matthieu.
