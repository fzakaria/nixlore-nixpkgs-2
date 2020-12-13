From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix firefox wrapper
Date: Sun, 13 Dec 2020 14:15:52 +0000
Message-ID: <105796.c744014117@nixpkgs.nixlore.dev>
In-Reply-To: <105796@nixpkgs.nixlore.dev>
References: <105796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105796#issuecomment-744014117
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
> Now, what should this config look like if we were to use nix to manage common extensions like ublock-origin and maybe an obscure one that's not packaged yet and we'll need to provide the urls and hashes?
> 
> ```
> programs = {
>   firefox = {
>     enable = true;
>   };
> };
> ```

You can use something like
```nix
{
environment.systemPackages = 
  let noscript = pkgs.fetchFirefoxAddon {
      name = "noscript";
      url = "https://addons.mozilla.org/firefox/downloads/latest/noscript/latest.xpi";
      sha256 = "sha256-Pj4AAm22plzV7rvkosIU/X70N8j00X+lkchfYeq50eU=";
    };
  in [ (firefox.override { nixExtensions = [ noscript ]; }) ];
}
```
The hash can be obtained by not e.g. specifying one, and trying to build.
The way the url is chosen here, you will get a hash mismatch once the version changes. You can use a version specific url instead (more principled approach, but then you need to actively track updates I guess, at least until there is some tooling / effort in nixpkgs proper).
