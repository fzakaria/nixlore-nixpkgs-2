From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovimUtils: pass plugin config with plugin
Date: Thu, 27 May 2021 22:29:42 +0000
Message-ID: <120445.c849983430@nixpkgs.nixlore.dev>
In-Reply-To: <120445@nixpkgs.nixlore.dev>
References: <120445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120445#issuecomment-849983430
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this also broke my configuration (plugins an custom rc are missing) which uses the standard `neovim.override` and still works with 4aa2e32246c.

```nix
neovim.override {
  configure = {
    packages.foo.start = [ vimPlugins.ale ];
    customRC = ''
      :help ale
    '';
  };
}

```
