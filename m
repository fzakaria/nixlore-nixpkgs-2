From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: init at v0.11.1
Date: Sat, 08 Aug 2020 09:34:47 +0000
Message-ID: <94659.r463791329@nixpkgs.nixlore.dev>
In-Reply-To: <94659@nixpkgs.nixlore.dev>
References: <94659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94659#pullrequestreview-463791329
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this can be enabled for all Unix platforms.

Also, it seems that the `tk` command supports bash completions. Would be nice to add them as well. Something like the following in `postInstall` should work (untested):

```
echo "complete -C $out/bin/tk tk" > tk.bash
installShellCompletion tk.bash
```

(And add `installShellFiles` to `nativeBuildInputs`).
