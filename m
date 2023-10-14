From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious messages when setting environment.usrbinenv to null
Date: Sat, 14 Oct 2023 13:45:46 +0000
Message-ID: <260658.c1762920850@nixpkgs.nixlore.dev>
In-Reply-To: <260658@nixpkgs.nixlore.dev>
References: <260658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260658#issuecomment-1762920850
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't like the extra operations. Those just make it slower and more chaotic.
The nicest solution would involve improving `mkdir` itself.
Short of that, you could `test -d` and only run `rmdir` if it makes sense to do so.

Something like `if test -e /usr/bin; then rmdir /usr/bin; fi` and the same line for `/usr`.
This actually also makes it ever so slightly faster in the common case, because `test` does not create a process.
