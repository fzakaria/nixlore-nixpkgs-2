From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/availableKernelModules: add cherry hid
Date: Thu, 26 Aug 2021 21:04:54 +0000
Message-ID: <111595.c906741865@nixpkgs.nixlore.dev>
In-Reply-To: <111595@nixpkgs.nixlore.dev>
References: <111595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111595#issuecomment-906741865
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should try to add the detection to `nixos-generate-config` rather than add the module into the default list for everybody.

I don't think, that a detection by nixos-generate-config is enough, because
- nixos-generate-config is usually only run once during the initial installation; but keyboards quite often get replaced later.
- As user, I expect that if one USB-keyboard works, all USB-keyboards work. As user, I think it's quite strange that after replacing the keyboard, I may not be able to boot anymore...

But I'm wondering why not all USB-keyboards at least basically work with hid_generic. It's ok, when special keys/special features of a keyboard do not work during boot, but the basic keys should work and shouldn't require a special module in my opinion.
So: Is there a way to use hid_generic as fallback?
