From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver doesn't support multiple GPU setups
Date: Sat, 09 Jan 2021 15:41:24 +0000
Message-ID: <108018.c757324604@nixpkgs.nixlore.dev>
In-Reply-To: <108018@nixpkgs.nixlore.dev>
References: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018#issuecomment-757324604
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, special casing some keys does not sound unreasonable to me. It somewhat increases complexity however, that's the implementer's call to make I guess.
I think `Option = [ "DPI" "96 x 96" ];` is not going to fly if it is expected that you can set option twice (no idea if it's really possible, just gessing)
```
Option "Foo" bar
Option "Baz" bar2
```
does not easily map to an attrset, because you can't set the key "Option" twice in nix. That's the kind of gotchas you need to be careful of when designing RFC 42 `settings` options I think.
