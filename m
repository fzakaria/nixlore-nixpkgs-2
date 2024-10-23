From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: ignore global and user git config
Date: Wed, 23 Oct 2024 10:44:27 +0000
Message-ID: <256628.c2431706314@nixpkgs.nixlore.dev>
In-Reply-To: <256628@nixpkgs.nixlore.dev>
References: <256628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256628#issuecomment-2431706314
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found another problem related to this commit. In some circumstances, the home folder ends up containing files without the write bit set. I think this is because it's setting up the files the same way they would be in the Nix store. This makes the cleanup function fail with errors like this:

```
rm: can't remove '/homeless-shelter/.local/share/nix/root/nix/store/abcef-some-file': Permission denied
```

I'm not sure exactly what causes this to happen, but for me it happens when I run `nix-prefetch-git` in a [bubblewrap](https://github.com/containers/bubblewrap) shell. Example repro [here](https://gist.github.com/thomasjm/52217895ba0cf551179b67085b79a628).

The fix here works for me: https://github.com/NixOS/nixpkgs/pull/350683.
