From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Thu, 16 Sep 2021 16:08:18 +0000
Message-ID: <137512.c921036833@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-921036833
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clang temp file problem is certainly there:

```
❯ nix-info -m                
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(azuwis): `"darwin, home-manager, nixpkgs-21.11pre313955.b72ad04a8a3"`
 - channels(root): `""`
 - nixpkgs: `/Users/azuwis/.nix-defexpr/channels/nixpkgs`

❯ nix-shell --pure -p stdenv

[nix-shell:/private/tmp]$ echo 'int main(void) { return 0; }' > a.c

[nix-shell:/private/tmp]$ clang -o /dev/null a.c
mktemp: failed to create file via template '/dev/null.XXXXXX': Permission denied
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
