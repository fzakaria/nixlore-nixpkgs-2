From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polkit apparently taking 11.15 GB in the store
Date: Wed, 30 Dec 2020 00:43:18 +0000
Message-ID: <107915.c752288039@nixpkgs.nixlore.dev>
In-Reply-To: <107915@nixpkgs.nixlore.dev>
References: <107915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107915#issuecomment-752288039
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just an artefact of the way `nix-du` labels its output nodes. It’s not telling you that `polkit` is taking up 11.15 GB; it’s telling you that if you were to remove *everything on your system that depends* on `polkit`, you’d save 11.15 GB.
```console
$ nix-du --help
nix-du 0.3.3

This program outputs a graph on stdout in the dot format which may help you figuring out which gc-roots should be
removed in order to reclaim space in the nix store.

To get started, if you are interested in freeing, say, 500MB, run
`nix-du -s 500MB | tred | dot -Tsvg > /tmp/blah.svg`
and then view the result in a browser or dedicated software like zgrviewer.

Without options, `nix-du` outputs a graph where all nodes on which the same set of gc-roots depend are coalesced into
one. The resulting node has the size of the sum, and the label of an arbitrary component. An arrow from A to B means
that while A is alive, B is also alive.

As a rule of thumb, a node labeled `foo, 30KB` means that if you remove enough roots to get rid of this node, then you
will free `30KB`. The label `foo` may or may not have a meaning.
```
The actual size of `polkit` itself is
```console
$ nix path-info -hs "$(nix eval --raw -f '<nixpkgs>' polkit)"
/nix/store/nzxrv1g1mn423dzyzpv3hs6n97502wdg-polkit-0.118-bin	 146.8K
```
and the total size of the closure of `polkit`’s dependencies is
```console
$ nix path-info -hS "$(nix eval --raw -f '<nixpkgs>' polkit)"
/nix/store/nzxrv1g1mn423dzyzpv3hs6n97502wdg-polkit-0.118-bin	 232.2M
```
which you can break down individually with `nix path-info -hrs`.
