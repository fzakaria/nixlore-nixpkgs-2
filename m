From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] saber: init at 0.3.15
Date: Wed, 16 Nov 2022 12:33:43 +0000
Message-ID: <201075.c1316949343@nixpkgs.nixlore.dev>
In-Reply-To: <201075@nixpkgs.nixlore.dev>
References: <201075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201075#issuecomment-1316949343
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The `vendorHash` for `saber` is `sha256-3aa7b1O7rE+WmpUOYMXXwqvGiWIDBrztl9/ZkeB9E4s=`.
> 
> I get `sha256-U2VROQPIRxF8KVupcnQTqOoJtiaQz+UMXn4O0AD8B+8=`. Is this deterministic?

Hmm, I tried again with your latest init commit and got another hash again. Perhaps something to do with my `.packages` modifications broke the reproducibility?

@mkg20001 if you could take a look at this I'd appreciate it as I don't fully understand how this builder works. Ideally it should be updated to let the wrapped `flutter` supply the build dependencies as well, it doesn't need to do any of that itself anymore (other than patching the RUNPATH of the build outputs).
