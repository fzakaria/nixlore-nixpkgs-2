From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to import pandas when using `nix run`
Date: Mon, 08 Jun 2020 16:07:14 +0000
Message-ID: <89811.c640723889@nixpkgs.nixlore.dev>
In-Reply-To: <89811@nixpkgs.nixlore.dev>
References: <89811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89811#issuecomment-640723889
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! It's a bit of a problem with the UX of nix that there are multiple ways of doing things and not all of them work as expected. You're hitting a general problem that usually with nix you're not supposed to directly consume libraries, but rather executables.

You can however usually find examples on what the recommended way of doing things is in the nixpkgs manual:
For example the recommended way of getting a python interpreter that knows about pandas is documented in [15.17.1.1.3. Temporary Python environment with nix-shell
](https://nixos.org/nixpkgs/manual/#user-guide)

```bash
nix-shell -p 'python35.withPackages(ps: with ps; [ pandas ])'
```
It also mentions that directly using the libraries is discouraged

> The other method, which is not recommended, does not create an environment and requires you to list the packages directly,
> ```
> $ nix-shell -p python35.pkgs.numpy python35.pkgs.toolz
> ```

I think the later only works in case of `nix-shell` because in contrast to `nix run` it actually exports a PYTHONPATH environment variable. the `withPackages` solution works in both cases though because it doesn't rely on the presence of that environment variable.
