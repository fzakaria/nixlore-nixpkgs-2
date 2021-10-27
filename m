From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber
Date: Wed, 27 Oct 2021 01:38:24 +0000
Message-ID: <106128.c952462792@nixpkgs.nixlore.dev>
In-Reply-To: <106128@nixpkgs.nixlore.dev>
References: <106128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106128#issuecomment-952462792
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arcnmx would you mind getting that module into nixpkgs now that upstream pipewire is nudging people more towards wireplumber? See also: #142865 . If not, and if that is alright with you, I can try to get it mangled into a shape that can be merged.

I tried copying your module into my local nixpkgs tree on top of that PR, but ran into a problem:
```
The option `services.pipewire.wireplumber.access.rules.<name>.matches.*.*.subject' is used but not defined.
```
(I moved it from `services.wireplumber` to `services.pipewire.wireplumber`, I think this sort of hierarchy makes more sense.)

In lieu of this we should probably hide or do away with the enable options for the individual session managers and instead enable them based on a `services.pipewire.sessionManager` enum.
