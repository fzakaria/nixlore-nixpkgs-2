From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim setup broken on unstable
Date: Tue, 11 Jan 2022 11:58:23 +0000
Message-ID: <154299.c1009894385@nixpkgs.nixlore.dev>
In-Reply-To: <154299@nixpkgs.nixlore.dev>
References: <154299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154299#issuecomment-1009894385
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried to find the plugin which causes the issue and I am not sure, but it is most likely one of these:

```
ncm2
ncm2-ultisnips
ncm2-bufword
ncm2-path
ncm2-tmux
ncm2-look
ncm2-otherbuf
```

Although when I remove them, I get another error (but not the same, so it seems that one or several of these plugins is the issue):

```
builder for '/nix/store/csg2sx96ryqpcvn7j52m22gwzkllyryp-neovim-0.6.1.drv' failed with exit code 1; last 10 log lines:
  E1208: -complete used without -nargs
  line  460:
  E1208: -complete used without -nargs
  line  464:
  E1208: -complete used without -nargs
  line  468:
  E1208: -complete used without -nargs
  remote/host: python3 host registered plugins []
  remote/host: generated rplugin manifest: /nix/store/qv8y74i5f6jx2ysa8smgqi5hpq1w8v3z-neovim-0.6.1/rplugin.vim
  Generating rplugin.vim failed!
cannot build derivation '/nix/store/p370qschm8l712g0llps4dnwxanlmany-nvim.drv': 1 dependencies couldn't be built
```

Not sure how to get the full build log.
