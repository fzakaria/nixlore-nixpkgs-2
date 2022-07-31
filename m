From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: most plugins not working
Date: Sun, 31 Jul 2022 21:39:19 +0000
Message-ID: <177926.c1200505330@nixpkgs.nixlore.dev>
In-Reply-To: <177926@nixpkgs.nixlore.dev>
References: <177926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177926#issuecomment-1200505330
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also seen this issue and researched it a bit. Here's what I found:

* https://github.com/netdata/netdata/issues/9166
* https://github.com/netdata/netdata/issues/9156
* https://github.com/netdata/netdata/pull/9158

The change from the pull request in question is already applied to the current Netdata version in `nixpkgs`:
```sh
 > grep -A1 pluginsd_space $(nix show-derivation nixpkgs\#netdata | jq -r .\[].env.src)/parser/parser.c 
    if (unlikely(!find_keyword(input, command, PLUGINSD_LINE_MAX, pluginsd_space)))
        return 0;
```
I also thought it was due to `services.netdata.python.enable` not being enabled, but it has no effect.
