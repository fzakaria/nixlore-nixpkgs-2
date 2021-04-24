From: "pniedzwiedzinski" <pniedzwiedzinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_cosmopolitan_libc_for_"=CE=B1c=CF=84=C2=B5=CE=B1lly_p=CE=B4?= =?utf-8?q?r=CF=84=CE=B1bl=CE=B5_=CE=B5x=CE=B5c=C2=B5=CF=84=CE=B1bl=CE=B5"?= =?utf-8?q?s?=
Date: Sat, 24 Apr 2021 22:06:42 +0000
Message-ID: <113195.c826159546@nixpkgs.nixlore.dev>
In-Reply-To: <113195@nixpkgs.nixlore.dev>
References: <113195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113195#issuecomment-826159546
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A hack around the problem:
> 
> ```
> #!@shell@
> cp @original@ $TMP/@name@
> chmod +w $TMP/@name@
> exec @name@ "$@"
> ```

This makes it less reproducible though. Another idea is to just run the executable during the install phase, but I'm not sure how to safely do this. 

NixOS packages are not meant to be portable, as the same package on different systems will still produce different nar/hash. Still, having ability to produce cross platform programs without setting up pipelines is still a great idea and I think this is what we can leverage from cosmopolitan.
