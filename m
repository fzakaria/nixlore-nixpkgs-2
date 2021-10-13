From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexchat: 2.14.3 -> 2.16.0
Date: Wed, 13 Oct 2021 16:39:57 +0000
Message-ID: <141530.c942488870@nixpkgs.nixlore.dev>
In-Reply-To: <141530@nixpkgs.nixlore.dev>
References: <141530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141530#issuecomment-942488870
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This new version of `hexchat` uses python cffi. Currently the application runs, but I am getting the following output in the terminal:
>
> ```
> $ result/bin/hexchat
> Failed to initialize the Python-CFFI embedding logic:
> 
> Traceback (most recent call last):
>   File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
>   File "<frozen importlib._bootstrap>", line 984, in _find_and_load_unlocked
> ModuleNotFoundError: No module named '_cffi_backend'
> 
> From: _hexchat_embedded
> compiled with cffi version: 1.14.6
> _cffi_backend module: not loaded
> sys.path: ['/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python39.zip', '/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9', '/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/lib-dynload', '/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/site-packages']
> 
> function _hexchat_embedded._on_plugin_init() called, but initialization code failed.  Returning 0.
> ```
>
> Is this an issue? If so, any clues on how to fix it?

Fixed with `wrapProgram`.
