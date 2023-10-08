From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot execute dotnet generated binary files on NixOS
Date: Sun, 08 Oct 2023 02:25:46 +0000
Message-ID: <166467.c1751896815@nixpkgs.nixlore.dev>
In-Reply-To: <166467@nixpkgs.nixlore.dev>
References: <166467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166467#issuecomment-1751896815
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Configure your system to set [...] `DOTNET_ROOT` [...] using per-project `shell.nix` or similar

Something like this?
```nix
pkgs.mkShell {
	packages = [ pkgs.dotnet-sdk ]; # including dotnet-runtime here means the CLI is its copy and it doesn't see the SDK...
	shellHook = ''export DOTNET_ROOT="${pkgs.dotnet-runtime}"'';
}
```
Can't the `dotnet-runtime` package include a hook for this in `/nix-support`?
