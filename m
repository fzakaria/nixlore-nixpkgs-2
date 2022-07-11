From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: remove vim-addon-manager support
Date: Mon, 11 Jul 2022 18:11:35 +0000
Message-ID: <179039.c1180714263@nixpkgs.nixlore.dev>
In-Reply-To: <179039@nixpkgs.nixlore.dev>
References: <179039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179039#issuecomment-1180714263
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to understand that maintaining 4+ managers should be no brainer
if plugins are standard plugins thus just augment runtimepath+= and are happy.

https://github.com/MarcWeber/vim-addon-manager/issues/188
https://github.com/MarcWeber/vim-addon-manager/issues/189
-> :packadd does what VAM does, but VAM was about much more

Having an addon-info.json file allowing dependencies to be declared
Having a vim-pi repository to turn the mess on vim.org (the scripts .tar.gz) 
into a machine readable format with patches to allow making the work on
installing by name - also trying to disambiguate if names have been chosen
multiple times.

However packadd fails on differentiating install / load time.
After installing you might want to generate tags by using :helptags

The nix code allows having vim-for-user-x and many x.
So Using_Home_Manager is not a replacement for such use case.
Eg if you maintain multiple servers having to manage HOME for many accounts is
just ...

So what exactly is your issue with VAM - why is it causing trouble ?

When I created VAM there was no community lead there was no manager.
There was no sane way to activate plugins once you open a .py file
but loading .py related viml code slowed vim down. The lazy loading thing.
Autolad etc appeared later if I recall correctly.

VAM has flaws:

  - viml only (thus no paralell installs). Could be wmorked around by using a
    json based file

  - not many users


The json based file I thought might look like this.
And it already kinda works.

```
call vam#Scripts(expand('~/.vim-scripts'), {})
contents like

{'name': 'vim-addon-surround'}
{'name': 'vim-addon-toc'}
{'filename_regex': '\%(\%(l\)hs\|cabal\)$', 'name': 'vim-addon-haskell'}
{'filename_regex': '\%(php\|inc\|php.inc\|hsc\|lhs\)$', 'names': ['phpcomplete','vim-addon-xdebug', 'vim-addon-php-manual']}
{'filetype_regex': '\%(cabal\|hs\|hsc\|lhs\)$', 'name':  'vim-addon-haskell'}
{'filetype_regex': '\%(rb)$', 'names': ['vim-ruby', 'vim-addon-rdebug', 'vim-addon-ruby-debug-ide', 'textobj-rubyblock' ]}
```

My past is like 

- packaging Haskell (hack-nix) trying to reinvent cabal's dependency resolution
  within Nix dumpnig hackage to nix format. Of course performance issues and
  more turned it into 'lets try latest version and' .. yeah

- failing with cabal2nix this year thus rewrtiing my code using typescirpt

- nixpkgs-ruby-overlay

- trying Python packages, failing , causing damage no master that time
  since then I stopped committing. Todays consensus is always use PR
  cause things turned too complex

- vim-addon-vim2nix or such

Each time wasting time and pain to write the code.

Summing up:

https://github.com/MarcWeber/nix-comment-updater
That's a simple way to keep packages up to date for the future.
Its a complete rewrite of my old haskell based code simple but good enough.

So check it out provide feedback.

But how to package YouCompleteMe correctly ?
With steam-run you can install --rust-completer
But the python code downloads rust and runs a shell file.

So its kind of nightmare. The fix is creating a new platform which
allows source to be put on like github with custom dev env like vscode or vim 
with derived contetns like the compliaction result.

Then people would 'fix' the packages and it would just work.

If you're intersted on discussing this level let me know.

I don't mind VAM being removed. I'll keep local patches.
But I doubt VAM is your problem so point me to the issues 
so that we can get to the root of it and understand it.

And if you want to unify the mess you need to start on a different level.
You're welcome to discuss this with me.

Pathogen didn't run helptags at the beginning but its what more users knew.

I also tried making it easier for the Vim community to organize itself
by providing a wiki everybody can simply join using git in the background
to allow fast editing:
http://vim-wiki.mawercer.de/wiki/topic/vim%20plugin%20managment.html

But reality is that Shougas manager was written cause he didnn't know about
VAM. Vundle hat different design goals (let's try ..) and Pathogen I forgot.
Didn't implement all of VAM's features like :helptags or added them later.
All missing out on vim-pi's idea providing human friendly usable names for
plugins having different numbers but same names.
