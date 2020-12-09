From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi-pdfreader 2.01
Date: Wed, 09 Dec 2020 21:34:57 +0000
Message-ID: <96647.c742077412@nixpkgs.nixlore.dev>
In-Reply-To: <96647@nixpkgs.nixlore.dev>
References: <96647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96647#issuecomment-742077412
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spiderbit how do you install `kodi`? I'm guessing something like ...
```
environment.systemPackages = [ pkgs.kodi ];
```

Can you try this:
```
environment.systemPackages = with pkgs; [
  (kodi.override {
    plugins = [ kodiPlugins.pdfreader (pythonPackages.pillow // { extraRuntimeDependencies = []; }) ];
  })
];
```

:thinking:
