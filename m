From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs say lustrate "won't touch", but it duplicates
Date: Mon, 04 Oct 2021 05:37:09 +0000
Message-ID: <140385.c933158321@nixpkgs.nixlore.dev>
In-Reply-To: <140385@nixpkgs.nixlore.dev>
References: <140385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140385#issuecomment-933158321
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we add the paths from the lustrate file to here
> 
> https://github.com/NixOS/nixpkgs/blob/612a8fa189dd1a9499d1c12d2b0d0bc3cf5b8969/nixos/modules/system/boot/stage-1-init.sh#L425
> 
> 
> Then they wouldnt be touched

I like how that code actually doesn't touch them. The issue with this code though is that it can only handle top-level directories.

For subdirectories (eg `/etc/nixos` or `/home/jasonwoof`) it's kinda tricky to move everything except them, so I think probably the best solution for subdirectories is to wait until after all the top-level directories (`/*`) are moved and then create the parent directories in the new root, then move the "keepers" back in place. This method also works as-is with top-level directories/files.

I looked at the code around the `cp -av ...` line you mentioned. It is doing exactly that, except it's copying them back into place instead of moving them back. can we just replace `cp -av` with `mv` ?

The whole lustrate thing doesn't duplicate `/nix`, so I don't think it's weird to also not duplicate the directories/files in `NIXOS_LUSTRATE`. I suspect that `/nix` is not duplicated because it can be large, and this is also true of the directories people add to `NIXOS_LUSTRATE`.
