From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 30 Nov 2020 20:54:30 +0000
Message-ID: <97392.c736037078@nixpkgs.nixlore.dev>
In-Reply-To: <97392@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#issuecomment-736037078
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discussion on IRC, here is my take on this.

I think we need an abstraction over this, because, as @Infinisil stated, it could be used in few places in nixpkgs, instead of having, shall I call them hacks?, stuff like `lib/strings-with-deps.nix` which makes it hard to determine a definitive place for where your entry will end up[1].

This abstraction can be, in my opinion, anything, as long as it is just generic enough for wide usage, but not too generic so modules don't have to re-implement too much (untested) logic in their definition.

Which brings me to my next point, testing. Having an abstraction also means that it can be thoroughly tested and vetted. If each module that needs this starts to re-implement its own logic for this, we will probably end up with some of them not getting it quite right and edge cases where the resulting configuration will not be the expected result.

Onto an example, I am using this for #105319. The relevant places to look are:
* [the declaration of the option using `orderOf`](https://github.com/NixOS/nixpkgs/pull/105319/commits/cdee411078b936ee7159644b7f7c4989f1fe5bf1#diff-b08ed0eadd5d6b3a3da3a911d502ff1de42cc47bc4bd0c296576a247fd4ac96fR63-R66)
* [how it is defined](https://github.com/NixOS/nixpkgs/pull/105319/commits/cdee411078b936ee7159644b7f7c4989f1fe5bf1#diff-d184868c5f4890d78723c5f9a92edf1aba9d899e821a76cbbe0ab19e03d9da4aR39)
* how to override it from your configuration: `security.pam.services.login.account.krb5.order = mkForce 1500;` (forget about the `mkForce`, the orders might just be `mkDefault`ed in the end)

I wouldn't have wanted to re-implement the logic proposed here. As it turns out, it was available as a type, but it would have worked just as well with a function to call inside the `apply` argument of the option using it.
