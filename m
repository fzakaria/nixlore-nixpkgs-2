From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-generate-config: include new device ID for virtio_scsi
Date: Tue, 18 Apr 2023 17:48:27 +0000
Message-ID: <123357.c1513572814@nixpkgs.nixlore.dev>
In-Reply-To: <123357@nixpkgs.nixlore.dev>
References: <123357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123357#issuecomment-1513572814
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Emphasis added by me. Let's future proof this and check for all possible Device IDs?

Semantically this seems wrong to me -- we're not looking for "any virtio device", we're looking for VirtIO SCSI hosts (virtio_scsi module). The documentation you linked clearly says that's 0x1040 (base) + 8 (SCSI host device ID) = 0x1048, or 0x1004 for transitional. My reading of the docs is that no other value should be used for a virtio scsi host.

I found this PR because someone told me today they hit this problem on a Hetzner cloud instance. This seems like a footgun we should get rid of. Any objection to merging this as is, given what I've mentioned in the previous paragraph?
