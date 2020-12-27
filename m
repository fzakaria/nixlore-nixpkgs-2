From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: disable module signing
Date: Sun, 27 Dec 2020 09:27:55 +0000
Message-ID: <107625.r558915030@nixpkgs.nixlore.dev>
In-Reply-To: <107625@nixpkgs.nixlore.dev>
References: <107625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107625#pullrequestreview-558915030
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of this change.

The lockdown feature is a feature that restricts root from performing certain actions. On a 'regular' NixOS machine that does not make much sense, since root could just build and reboot into a kernel that does allow the desired operations.

To make effective use of the lockdown feature, you'd build a hardened image with just the things you need and make sure root cannot reboot into different kernels, using for example EFI Secure Boot (or other mechanisms for other deployment scenario's). Doing that correctly requires some reading and configuration work - if you're going that far anyway, it would be a good idea to customize the kernel build configuration and only include the features you want to be available for that particular use case (either baking them into the kernel directly and not using modules at all, or using module signatures).

I think it's reasonable to have module signatures and lockdown disabled for 'regular' NixOS installations - I think the advantage of having reproducible kernel images outweighs the disadvantage of having to explicitly enable the feature when you need it. We should probably mention it in the release notes - ideally we could point to some documentation on how to effectively use lockdown, though the latter is probably beyond the scope of this PR.
