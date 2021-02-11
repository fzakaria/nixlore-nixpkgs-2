From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-20.09 AMI ignores user-data
Date: Thu, 11 Feb 2021 21:24:46 +0000
Message-ID: <112354.c777801726@nixpkgs.nixlore.dev>
In-Reply-To: <112354@nixpkgs.nixlore.dev>
References: <112354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112354#issuecomment-777801726
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually one of the images we generated for use with https://github.com/input-output-hk/bitte and the source for the service you found is at https://github.com/input-output-hk/ops-lib/blob/zfs-image/zfs/amazon-shell-init.nix

As you found, it simply sources the user_data and expects it to be a shell script.

An example of its use is at https://github.com/input-output-hk/bitte/blob/master/modules/terraform.nix#L669-L682 where it helps get autoscaling instances to rebuild themselves faster using nix flakes and a matching binary cache.

So yes, it's definitely not one of the official NixOS AMIs, but I can see how the name might be confusing.
