From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 3.12.0 -> 3.13.0
Date: Wed, 27 Apr 2022 13:05:56 +0000
Message-ID: <170587.c1110976875@nixpkgs.nixlore.dev>
In-Reply-To: <170587@nixpkgs.nixlore.dev>
References: <170587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170587#issuecomment-1110976875
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) LGTM

2) Can we take this opportunity to improve the troubleshooting documentation for `prisma-engines` to avoid the case of #170550?

I suggest adding troubleshooting information to bottom of file, like: 
```
### Troubleshooting
# Here's an example application using Prisma with Nix: https://github.com/pimeys/nix-prisma-example
# At example's `flake.nix` shellHook, notice the requirement of defining environment variables for prisma, it's values will show on `prisma --version`.
# Read the example's README: https://github.com/pimeys/nix-prisma-example/blob/main/README.md
# Prisma requires 2 packages, `prisma-engines` and `nodePackages.prisma`, to be at *exact* same versions.
# Certify at `package.json` that dependencies "@prisma/client" and "prisma" are equal, meaning no caret (`^`) in version.
# Configure NPM to use exact version: `npm config set save-exact=true`
# Delete `package-lock.json`, Delete `node_modules`. Run `npm install`.
# prisma client is located at `node_modules/.bin/prisma`.
# Run `./node_modules/.bin/prisma --version` and check if both prisma packages versions are equal, current platform is `linux-nixos`, and other keys equal to the prisma environment variables you defined for prisma.
# Test prisma with `generate`, `db push`, etc. It should work. If not, open an issue.
```

@pimeys Feel free to improve on it. I haven't covered everything. You know this better than I. :-)

3) Prisma needs a test. We don't have to do this at this PR. But it would be really good having a test testing the example from GitHub.
