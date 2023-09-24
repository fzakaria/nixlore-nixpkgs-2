From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor pianoteq.
Date: Sun, 24 Sep 2023 21:02:05 +0000
Message-ID: <256927.c1732668573@nixpkgs.nixlore.dev>
In-Reply-To: <256927@nixpkgs.nixlore.dev>
References: <256927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256927#issuecomment-1732668573
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, but how do you pass those variables? The only viable solution I found was to tweak nix-daemon systemd unit, which is also stored in /nix/store.

```
nix.envVars = {
  NIX_MODARTT_USERNAME = "...";
  NIX_MODARTT_PASSWORD = "...";
};
```

Now that you mention it, it took me a while to figure this out too. I don't think this is well documented.

In practice I put those values in a gitignored file, but you can probably use some [secret-management solution](https://nixos.wiki/wiki/Comparison_of_secret_managing_schemes) too.

> Not sure I follow how this would work. Could you provide an interface of what you want to see? For example, what should I put into configuration.nix in your version of things?

Pretty much what you wrote in this PR:

```
environment.systemPackages = [
...
  (pkgs.pianoteq.mkPianoteq rec {
    name = "stage-8";
    mainProgram = "Pianoteq 8 STAGE";
    startupWMClass = "Pianoteq STAGE";
    version = "8.1.3";
    src = requireFile {
      name = "pianoteq_stage_linux_v813.7z";
      url = "https://www.modartt.com/download";
      sha256 = "1x70hl15ql8i7g78mmhsfn5z1w5y41lxi9w8fnw779wl7dywj1a6";
    };
  })
];
```

We just need to put `mkPianoteq` and the other functions in the final set to enable this I think.
