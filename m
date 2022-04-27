From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 3.12.0 -> 3.13.0
Date: Wed, 27 Apr 2022 14:10:21 +0000
Message-ID: <170587.rc859849019@nixpkgs.nixlore.dev>
In-Reply-To: <170587.patch.3a33b00fd8d8@nixpkgs.nixlore.dev>
References: <170587@nixpkgs.nixlore.dev> <170587.patch.3a33b00fd8d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170587#discussion_r859849019
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -62,3 +62,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> +### Troubleshooting
> +# Here's an example application using Prisma with Nix: https://github.com/pimeys/nix-prisma-example
> +# At example's `flake.nix` shellHook, notice the requirement of defining environment variables for prisma, it's values will show on `prisma --version`.
> +# Read the example's README: https://github.com/pimeys/nix-prisma-example/blob/main/README.md
> +# Prisma requires 2 packages, `prisma-engines` and `nodePackages.prisma`, to be at *exact* same versions.
> +# Certify at `package.json` that dependencies "@prisma/client" and "prisma" are equal, meaning no caret (`^`) in version.
> +# Configure NPM to use exact version: `npm config set save-exact=true`
> +# Delete `package-lock.json`, delete `node_modules` directory and run `npm install`.

```suggestion
# Delete `package-lock.json`, delete `node_modules` folder and run `npm install`.
```
English is not my native language. I did some searching:

`If one is referring to a container of documents, the term folder is more appropriate. The term directory refers to the way a structured list of document files and folders is stored on the computer.`

It seems in this case we want to delete a folder?

https://stackoverflow.com/questions/5078676/what-is-the-difference-between-a-directory-and-a-folder

What do you think? (You are the better ~~native~~ English speaker here.) It's your choice. :-)

Sorry about the back and forth, I know it sucks. (I solved it somewhat using clever alias for git.)
