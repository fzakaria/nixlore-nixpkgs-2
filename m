From: "stravid" <stravid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mailcatcher Ruby gem with native extension broken on macOS
Date: Tue, 01 Sep 2020 14:00:22 +0000
Message-ID: <96908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96908
X-GitHub-Login: stravid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `mailcatcher` package fails to build the native extension of the gem called `eventmachine`.

**To Reproduce**
`nix-shell -p mailcatcher`

**Expected behavior**
A Nix shell opens with the mailcatcher executable available.

**Additional context**
[Bundler Log](https://gist.github.com/stravid/500d7eb9f4c5b9bcc8d9d6fa0503e1c8)

On my Ubuntu machine it works as expected and I can confirm that the problem is also happening with an up-to-date macOS version.

Using `nixos-19.03` I managed to install the package only to run into this issue https://github.com/NixOS/nixpkgs/issues/85989.

My hopes that Nix will solve my dependency sorrows aren't completely crushed but I'm out of my depth in solving this. Any guideance is appreciated, I will gladly donate my time to fix this. Based on my digging and comparing of other Ruby gems with native extension that fail to build I think it has something to do with an incompatible compiler version.

Looking at these links

https://hydra.nixos.org/job/nixos/gcc-7/mailcatcher.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/gcc8/mailcatcher.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/gcc-9/mailcatcher.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/nixpkgs-20.03-darwin/mailcatcher.x86_64-darwin

it seems that the combination macOS and gcc9 is broken?

**Notify maintainers**
@zarelit @nicknovitski 

**Metadata**
~~~
  /nix/store/a237ncml10wr6jmykpn46ipd39lpj56c-DarwinTools-1
  /nix/store/rnngii904l0nrgri5vzj6jf2hz9g1k6k-nix-info
copying path '/nix/store/a237ncml10wr6jmykpn46ipd39lpj56c-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/rnngii904l0nrgri5vzj6jf2hz9g1k6k-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(david): `"nixpkgs-20.09pre240191.b9ba82ef8ad"`
 - nixpkgs: `/Users/david/.nix-defexpr/channels/nixpkgs`
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96908
