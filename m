From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix derivations setting `createFindlibDestdir` in `nix-shell`
Date: Wed, 26 May 2021 12:57:06 +0000
Message-ID: <121992.c848746496@nixpkgs.nixlore.dev>
In-Reply-To: <121992@nixpkgs.nixlore.dev>
References: <121992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121992#issuecomment-848746496
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've thought about it and I think overriding the `preInstall` hook may gives us trouble. For one I don't really like it because it becomes harder to use `preInstall` and overriding is probably compromised. More importantly though I think a lot of ocaml packages don't run the `preInstall hook due to `installPhases` like this:

```
  installPhase = "ocaml setup.ml -install";
```

I think the easiest could be to remove `createFindlibDestdir` altogether and insert the `mkdir` calls manually everywhere where it is needed. We don't really need to keep this around since the ecosystem seems to be converging on dune anyways. What do you think? I'm somewhat inclined to sacrifice myself and do the chore as well.
