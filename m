From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops doesn't build
Date: Thu, 04 Nov 2021 02:42:25 +0000
Message-ID: <138584.c960397582@nixpkgs.nixlore.dev>
In-Reply-To: <138584@nixpkgs.nixlore.dev>
References: <138584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138584#issuecomment-960397582
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix from #139986 is 44c267f9542df775af23836b881ee0e6697467f4.  So you can ask `nix-shell` to use that exact revision of nixpkgs to provide the instructions for building the `nixops` package that you've asked it for, like so:

```
nix-shell -p nixops -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/44c267f9542df775af23836b881ee0e6697467f4.tar.gz
```

Fair warning that, depending on how much of nixops's pre-requisites from that exact commit have been built & cached by hydra, you may have to wait for quite a lot of local builds before that command completes.  But of course they'll be cached in your `/nix/store` after that first run.
