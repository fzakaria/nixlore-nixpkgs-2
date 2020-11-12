From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: image builds (post #91084) fail when multiple are run at once
Date: Thu, 12 Nov 2020 20:53:27 +0000
Message-ID: <102494.c726336423@nixpkgs.nixlore.dev>
In-Reply-To: <102494@nixpkgs.nixlore.dev>
References: <102494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102494#issuecomment-726336423
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone have any suggestions for how we can get around these issues?

I haven't looked into this issue properly yet, but below is my hunch:

---


The executable created by `streamLayeredImage` reads the store paths twice when creating the docker archive because the `tar` format requires the file metadata to be written before the file contents. So, on the first read it computes **the size and the digest**, and it reads it again to actually add the contents to the tar archive. We expect the store paths contents to not change between those reads, otherwise I think we'd get the exact same kinds of errors you mentioned:

Size mismatch:

>    raise exception("unexpected end of data")                                                                                               
> OSError: unexpected end of data  

Digest mismatch:

> Digest did not match, expected sha256:d35ba6044a3cffbea7e46ec2bb1de2804badeda502c89ad57cb50bb95854cbcf, got sha256:d16690d9a3f21ef7433d7bfe8325bea55d7e4ce18ca13e928447746df14c3e0c

So, I don't know how that happens, but this suggests me that the store path contents are changing while the executable created by `streamLayeredImage` is running. This is causing the metadata calculated by the initial read to be different than the actual files in the store path, and things go bad after that.

> so maybe it's worth noting that I'm building multiple images in separate docker images with /nix mounted as shared, which I originally assumed wouldn't really impact this but might.

I am wondering if this is indeed the issue. I do not know how your setup works, but if one of those containers are overwriting a store path while `streamLayeredImage` result is running, I'd expect the above issues to happen. This would also explain why you only get the error on your CI, which I assume is more likely to run many builds at the same time.

This could be validated by checking whether the issue can be replicated while not sharing the /nix/store.

I hope this helps.
