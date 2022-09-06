From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: ensure we do not overwrite the partition table when EFI is in use
Date: Tue, 06 Sep 2022 22:52:13 +0000
Message-ID: <189935.c1238729223@nixpkgs.nixlore.dev>
In-Reply-To: <189935@nixpkgs.nixlore.dev>
References: <189935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189935#issuecomment-1238729223
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, if this was indeed caused by #178531 I guess that would have to be due a subtle change caused by the `mkIf` -> `optionalAttrs` changes. That's the only part where that PR affects the output unless you disable `useDefaultFilesystems`. The entry for the `/boot` filesystem looks suspicious. If I'm not mistaken, that always used to replace the user's filesystem entry for `/boot` when it was still using `mkIf` regardless of what `useBootloader` was set to, whereas now it doesn't change anything if `useBootloader` is false. (That allows you to supply your own mount for `/boot` when `useBootloader` is false although I'm not sure if that's super useful.) No idea if that's related to your case though.

The fix looks good but I'm probably not the right person to judge that.

If this is to be backported, should we merge #180310 first?
