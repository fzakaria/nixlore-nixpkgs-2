From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php.composer (with xml extension)
Date: Mon, 18 Sep 2023 11:46:40 +0000
Message-ID: <255860.c1723247571@nixpkgs.nixlore.dev>
In-Reply-To: <255860@nixpkgs.nixlore.dev>
References: <255860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255860#issuecomment-1723247571
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue and I see the problem in the `packages.json` file.

`nix build --impure --expr '((import ./. { }).php.withExtensions ({all, enabled}: enabled ++ [all.xml])).packages.composer' --keep-failed
`

Then `head /tmp/nix-build-composer-2.6.2.drv-0/source/packages.json`


```
❯ head /tmp/nix-build-composer-2.6.2.drv-0/source/packages.json

Warning: Module "xml" is already loaded in Unknown on line 0
{
    "packages": {
        "composer/ca-bundle": {
            "1.3.7": {
                "authors": [
                    {
                        "name": "Jordi Boggiano",
                        "email": "j.boggiano@seld.be",
```

That's the kind of issue that could potentially happen when using bash pipes to generate crucial files.
