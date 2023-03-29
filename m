From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: init at 1.1.1
Date: Wed, 29 Mar 2023 16:14:32 +0000
Message-ID: <217233.c1488909036@nixpkgs.nixlore.dev>
In-Reply-To: <217233@nixpkgs.nixlore.dev>
References: <217233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217233#issuecomment-1488909036
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool!  I can confirm this works on aarch64-darwin:

```
% echo $VOLTA_HOME

% nix run github:cideM/nixpkgs/add-volta#volta -- install node@lts
success: installed and set node@18.15.0 (with npm@9.5.0) as default
% nix run github:cideM/nixpkgs/add-volta#volta -- which node
/Users/nick/.volta/tools/image/node/18.15.0/bin/node
```

The package looks good to me as-is, although one thing I can suggest is including shell completions with `volta completion [shell]` and installShellFiles (https://nixos.org/manual/nixpkgs/stable/#installshellfiles).
