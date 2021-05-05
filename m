From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New GCE NixOS images can't be listed
Date: Wed, 05 May 2021 18:19:59 +0000
Message-ID: <121789.c832907448@nixpkgs.nixlore.dev>
In-Reply-To: <121789@nixpkgs.nixlore.dev>
References: <121789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121789#issuecomment-832907448
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @asymmetric We haven't switched from `nixos-cloud-images` bucket, see https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/gce/create-gce.sh#L6 which is the script that creates the images.
> I researched a bit if we can allow `compute.images.list` to all authenticated users but so far I haven't found a way, I see in the [documentation](https://cloud.google.com/compute/docs/images/managing-access-custom-images#share-images-publicly) they mention:
> 
> > Caution: Publicly shared images do not appear in the images list for users. Users must know the image name explicitly. Users cannot rely on getting the information by making an images.list request.
> 
> So maybe it's not even possible. If you find a way let me know and I can apply that, so far seems we can allow using the image given a name which is now hardcoded and updated in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/gce-images.nix#L13. Listing the bucket can be used but likely not very reliable as there might be images created for testing for example. But I guess we can have a policy to not leave images unless it's officially added.

I don't know how it works behind the scenes, but it would be interesting to have the images available for use equal to that of Debian for example, it would help a lot, both in the use and in the visualization of NixOS.

I'll see if I can find anything about it and comment again here.
