From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Jetbrains plugins
Date: Mon, 03 Oct 2022 08:22:27 +0000
Message-ID: <191341.r1127975330@nixpkgs.nixlore.dev>
In-Reply-To: <191341@nixpkgs.nixlore.dev>
References: <191341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191341#pullrequestreview-1127975330
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm have successfully used this PR to add [GitHub Copilot to IntelliJ and Clion in my own setup](https://github.com/rien/nixos-config/blob/3c97851e1874c6a05b5d459a858bb1591bf45f54/modules/intellij.nix#L33-L104). Thanks!

It is a bit unwieldy to use the functions here though, maybe an interface like this would be more ergonomic:
```nix
with pkgs.jetbrains;
let 
  copilot = mkJetbrainsPlugin {
     src = fetchJetbrainsPlugin {
       id = "1234";
       hash = "....";
     };
    buildInputs = with pkgs; [ patchelf gcc-unwrapped  ];
    build = ''
      # ... additional build steps
    '';
  };
in idea-ultimate.withPlugins [ copilot ]
```

Also, instead of adding exceptions for `specialPlugins`, we could provide a collection of plugins (`pkgs.jetbrains.plugins.copilot` for example).

What do you think?
