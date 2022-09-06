From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Tue, 06 Sep 2022 15:14:47 +0000
Message-ID: <189217.c1238292434@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1238292434
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A better solution might be to attempt to load `<driverLink>/lib/library.so` first, and falling back to loading `library.so` if that fails.

I suggest the reverse loading order, i.e. loading `library.so` first and failing back to `<driverLink>/lib/library.so`, which is useful if people want to use a different `library.so` by setting `LD_LIBRARY_PATH`.

Do you think this is the right thing to do to solve this issue? If so, I can write a patch if no one is faster than me.
