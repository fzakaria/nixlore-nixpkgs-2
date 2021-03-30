From: "Ambrevar" <Ambrevar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2020-10-23 -> 2021-03-27
Date: Tue, 30 Mar 2021 15:36:25 +0000
Message-ID: <117902.c810361824@nixpkgs.nixlore.dev>
In-Reply-To: <117902@nixpkgs.nixlore.dev>
References: <117902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117902#issuecomment-810361824
X-GitHub-Login: Ambrevar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I noticed that #- but decided to just keep it in (maybe it even works with CCL? I haven't tried)

It works with CCL indeed, but there are issues when dumping the image.
I need to work it out.

> Given the huge WebKit FFI-dependency, minor stuff like osicat does not look like worth optimising, especially with subsystem dependency lists hidden deeper inside etc.

It's not just for size optimization but rather because osicat is a
tricky dependency to work with because it tries to compile files to its
directory when it's loaded.
This can be avoided if the package is carefully built.  Just so you
know: if you run into issues with Osicat, feel free to remove it from
the Nyxt deps.
