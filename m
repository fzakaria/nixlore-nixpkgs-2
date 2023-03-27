From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuaPackage: throw instead of marking as broken package
Date: Mon, 27 Mar 2023 09:12:14 +0000
Message-ID: <219846.c1484786376@nixpkgs.nixlore.dev>
In-Reply-To: <219846@nixpkgs.nixlore.dev>
References: <219846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219846#issuecomment-1484786376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, restoring the ability to override the disabled state would probably fix the issue, so if you propose another approach, I'm OK with that.

But to me it seems that you're missing that `meta.broken = true;` will throw by default if you try to evaluate the package.  It's just that some parts of the package are exempt from that (like meta or the ability to override) and you can force an attempt to build by global settings.
