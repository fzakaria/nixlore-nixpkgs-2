From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: mark enableGlusterFS as broken
Date: Thu, 03 Jun 2021 18:07:52 +0000
Message-ID: <112358.c854074529@nixpkgs.nixlore.dev>
In-Reply-To: <112358@nixpkgs.nixlore.dev>
References: <112358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112358#issuecomment-854074529
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it did not. But unbreaking the samba package by disabling glusterfs would've been the right move IMO.

That would mean silently breaking the setup of anyone who had `sambaFull` and relied on `enableGlusterFS` whenever they updated. 

This is in no small part why I dislike these `Full` packages. With them we basically can't deprecate `enableFoo` and have it warn users who had manually enabled that, without breaking the setup of users who maybe didn't even know that `enableFoo` was a thing.

I suspect the right thing to do here is to ask around (matrix, discourse, issues) if anyone out there cares to maintain samba's glusterfs feature and if not we can just drop it.
