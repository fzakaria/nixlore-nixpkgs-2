From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reproducible squashfs images: hard links
Date: Fri, 26 Feb 2021 05:53:03 +0000
Message-ID: <114331.c786429452@nixpkgs.nixlore.dev>
In-Reply-To: <114331@nixpkgs.nixlore.dev>
References: <114331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114331#issuecomment-786429452
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if that's a complete solution because we have nix.autoOptimiseStore

Great point, I didn't realize that.

> This isn't really a Squashfs issue, as Mksquashfs does exactly what it is supposed to do

I agree

> But, I can see a reason why the source might use hardlinks (saving space), and where it might be desirable to instead store them as duplicates in the Squashfs image, as Squashfs doesn't need to hardlink them to save space. So I have added a -no-hardlinks option here

Awesome, thanks! With that we can go back to pretending hardlinks are an 'invisible' optimization, which probably makes most sense in the end.
