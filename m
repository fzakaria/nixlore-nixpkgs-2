From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat multiline.pl broken due to legacy Pod::Select being remove from perl
Date: Thu, 10 Dec 2020 15:52:36 +0000
Message-ID: <106506.c742607728@nixpkgs.nixlore.dev>
In-Reply-To: <106506@nixpkgs.nixlore.dev>
References: <106506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106506#issuecomment-742607728
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Pod::Select` is provided by `perlPackages.PodParser`, you can get a nix-shell which includes this module in `@INC` by using `nix-shell -p 'perl.withPackages(p:[p.PodParser])'`

In the case of `weechat` you can do something like this to get a Perl which includes this module:

```nix
    (weechat.override {
      configure = { availablePlugins, ...}: {
        plugins = with availablePlugins; [
          (perl.withPackages(p: [ p.PodParser ]))
        ];
      };
    })
```
