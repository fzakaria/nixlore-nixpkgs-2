From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sun, 30 May 2021 04:18:00 +0000
Message-ID: <124866.c850937180@nixpkgs.nixlore.dev>
In-Reply-To: <124866@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#issuecomment-850937180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note, that there are fundamentally two ways of package sharing:
> 
>     * overlays (optimize for closure size)
> 
>     * packages (optimize for reproducability)
> 
> 

* Overlays are an hard to use interface (one can easily run into infinite recursion, it's still not clear to me and others when to use previous/final or self:/super:).
* It becomes hard to maintain once you start merging overlays from many sources into one. The reason is that overlays can start overriding each other.
* It is non-obvious if I look at a nixos configuration that uses overlays, where my packages are actually coming from. 
* With package sets it is always obvious where they originate. One can easily query what a package set contains where as an overlay cannot be.
