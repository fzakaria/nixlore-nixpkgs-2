From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: add patch to fix build against 6.0 kernel headers
Date: Sat, 22 Oct 2022 06:33:15 +0000
Message-ID: <196146.c1287646522@nixpkgs.nixlore.dev>
In-Reply-To: <196146@nixpkgs.nixlore.dev>
References: <196146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196146#issuecomment-1287646522
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote this patch with the help of a friend. I did not get around to submitting it upstream, but if they already have an equivalent patch submitted there that's great too.

> They're exactly the same, except they have additional diffs in usb_close() and register_device().

You overlooked that my patch adds the allocation/free of heap-allocated child structs to the constructor/destructor of usb_handle. This is cleaner than what they are doing because it makes it impossible to accidentally delete the usb_handle without freeing the child structs too. But well, theirs will probably work too (except for leaking memory in some failure cases).
