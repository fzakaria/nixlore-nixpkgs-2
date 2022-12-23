From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add new_kernel_no_zfs image variants
Date: Fri, 23 Dec 2022 21:28:49 +0000
Message-ID: <207371.c1364345724@nixpkgs.nixlore.dev>
In-Reply-To: <207371@nixpkgs.nixlore.dev>
References: <207371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207371#issuecomment-1364345724
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like this. I just wonder... in periods when ZFS does evaluate (and those seem not rare above), it would seem more "economical" to only alias to `iso_minimal_new_kernel` instead of building additional one, meaning no ZFS _guaranteed_. (ISOs are relatively expensive for S3 and building on the farm.)

For posterity, that option was discussed in a NixOS dev chatroom at some point in the past, and was deemed undesirable. The problem is having the feature set of the iso flip and flop (ir)regularly. The published isos should be predictable in their feature set.

Here I decided to do the least objectionable change and only add new builds, but we could also remove the `new_kernel+zfs` variant from the job set. This can be done later too, if wanted.
