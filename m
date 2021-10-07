From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Thu, 07 Oct 2021 18:10:28 +0000
Message-ID: <124019.c938034753@nixpkgs.nixlore.dev>
In-Reply-To: <124019@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#issuecomment-938034753
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does load nss modules, but it doesn't implement the GETFD* calls, which expose the internal cache as a file descriptor.

I poked inside unscd code base, https://github.com/bytedance/unscd/blob/master/nscd.c#L615-L616 lists some things as "won't do. 

Can you elaborate a bit more on this? Is this why some nss lookups fall back to the (broken) local lookup? Would this not also be super unsafe to do for 32bit binaries on a 64bit nscd?
