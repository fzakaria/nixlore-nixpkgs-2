From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for building sd-image with a FS other than Ext4
Date: Sat, 02 Sep 2023 20:33:39 +0000
Message-ID: <252868.c1703935206@nixpkgs.nixlore.dev>
In-Reply-To: <252868@nixpkgs.nixlore.dev>
References: <252868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252868#issuecomment-1703935206
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, and welcome! :wave: 

So first of all, your issue...

... well done! Everything explained as needed, understandable, no problem here.

By the way, in my opinion filing a new issue in case of doubt that any other definitely apply is not a problem. You're making it easier to close any other issue if it ends-up not being exactly the same.

* * *

Now, about the image building. This is a long-standing issue, which has had some discussions happen around it in different avenues, and the general consensus at this point in time is that adding any more is a bad idea due to how they create *de facto* public APIs that people rely on, even if they never were intended to be.

Now, don't let yourself be discouraged *for your own usage*. **You can** edit the repo, make yourself an f2fs image, and it should work even when it references an upstream Nixpkgs commit without your generator ***because the generation derivation is not used by the final system***. So here, thankfully, you can eat your cake and have it too. Add an f2fs builder in your fork, generate your image, and as long as it works, no one is the wiser about whether or not it was generated or hand-crafted.

See also #23052 for the earliest (that I  know of) overall issue about that.

See also #42242 for another discussion especially about f2fs, and a previous PR in #106031.
