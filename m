From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: todoist-electron had been broken recently on 21.11-beta
Date: Wed, 15 Dec 2021 15:41:46 +0000
Message-ID: <147319.c994913079@nixpkgs.nixlore.dev>
In-Reply-To: <147319@nixpkgs.nixlore.dev>
References: <147319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147319#issuecomment-994913079
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no problems using `todoist-electron` with electron 16. 

@pshirshov looks like you're skipping the line in the wrapper that sets LD_LIBRARY_PATH (hence why the app could not find `libsecret` in your library path):

```
❯ cat $(which todoist-electron)
#! /nix/store/a54wrar1jym1d8yvlijq0l2gghmy8szz-bash-5.1-p12/bin/bash -e
export LD_LIBRARY_PATH='/nix/store/2nkjrh3za68vrw6kf8lxn6nq1dval05v-gcc-10.3.0-lib/lib:/nix/store/6l20vnpppmx7q12k6s1mjxg21nc6rp8j-libsecret-0.20.4/lib'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH
exec "/nix/store/ph5g8gpaaxl4v6mq1psqvzipxvi8w1pf-electron-16.0.4/bin/electron"  /nix/store/lbpipppbc9jsd25bbnrmif6gd83wzkdg-todoist-electron-1.0.1/share/todoist-electron/resources/app.asar "$@"
```

Try running the `export` line first from your own build of the wrapper (or just run the `todoist-electron` wrapper directly), and let me know if it still doesn't work for you?
