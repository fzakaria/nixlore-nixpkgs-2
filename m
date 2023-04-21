From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Fri, 21 Apr 2023 08:46:45 +0000
Message-ID: <216230.r1395318669@nixpkgs.nixlore.dev>
In-Reply-To: <216230@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#pullrequestreview-1395318669
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@tcheronneau and I worked together on this following my previous review of this at https://github.com/NixOS/nixpkgs/pull/216230#pullrequestreview-1386990130

I think this turned out very well :)

`consul-template` and `vault-agent` are very similar, but not quite the same.
Having both modules in a single file might be unusual, but the alternative would be an annoying amount of duplication.
`mkAliasOptionModuleMD` isn't a viable alternative, unfortunately.

Using `json` instead of `hcl` is a more nix-native approach and on par with `services.consul.extraConfig` (and my `services.vault` refactor, when I am done).

The free-form options can be fairly easily extended in the future, while also allowing for nuances between `consul-template` and `vault-agent` with `mkIf` and `optionalAttrs` and so on.

Can't speak for @tcheronneau, but I might end up adding some VM tests some time in the future :)

---

Minor nitpick: The commit message should probably be changed to `nixos/{consul-template,vault-agent}: init` (dropping the space between `, v`) or `nixos/consul-template,nixos/vault-agent: init`

---

I already DMed @tcheronneau my release note suggestion and the commit message nitpick.
But I am essentially repeating myself to provide a bit of context to other reviewers in public and with the intent that other reviewers don't review those two points just yet (because they can't read the private chat between @tcheronneau and me)
