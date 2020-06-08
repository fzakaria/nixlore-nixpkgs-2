From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to import pandas when using `nix run`
Date: Mon, 08 Jun 2020 16:49:23 +0000
Message-ID: <89811.c640746343@nixpkgs.nixlore.dev>
In-Reply-To: <89811@nixpkgs.nixlore.dev>
References: <89811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89811#issuecomment-640746343
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's definitely true that this a very confusing situation. However I don't think it's that simple to resolve.
The docs of `nix run` are not explicit enough in that they should state "run a shell that has all executables provided by the specified packages on $PATH".
In the end that's what you get, only that `pythonPackages.pandas` doesn't ship any executables and so you're stuck with a python that doesn't know about `pandas`. I imagine `nix run` could give a warning (or an error?) whenever there is nothing (=nonexistent directories such as `/nix/store/gqqfzhjnkd1bw8zxn6py7y4n9lk9p73q-python2.7-pandas-0.24.2/bin`) added to $PATH, however I don't believe one could make it suggest something like: "I guess you wanted `python.withPackages` instead" since I imagine this would require major changes to both `nix` and `nixpkgs`.
