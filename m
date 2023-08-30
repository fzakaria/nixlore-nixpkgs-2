From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_resholve_API:_Can=E2=80=99t_write_keep_directive_with_absol?= =?utf-8?q?ute_Nix-store_path?=
Date: Wed, 30 Aug 2023 21:24:37 +0000
Message-ID: <252360.c1699863134@nixpkgs.nixlore.dev>
In-Reply-To: <252360@nixpkgs.nixlore.dev>
References: <252360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252360#issuecomment-1699863134
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it might be a misfeature to make this work the way you're trying it--you don't need to interpolate the absolute store path into the script:

Now that I know that I can do `inputs = [ "${git}/libexec/git-core" ]`, I’m inclined to agree.

> The API could debatably be improved here by implicitly adding `package/libexec/*/` to the path and generate/collect lore for those locations. (I'm not _certain_ that'd be an improvement; I'd probably need to census existing libexec directories and see if the stuff in them is likely to clash with the contents of other `package/bin/` directories...)

I wouldn’t add `package/libexec/*/` to the path by default. It would be confusing because installing `git` or running `nix-shell -p git` doesn’t add `libexec/git-core` to your `PATH`.

The thing that would have really helped me here would have been improved documentation. [The current documentation says](https://github.com/NixOS/nixpkgs/blob/e8db8bb6baae0524a54747fc3207aaf8710d95ce/pkgs/development/misc/resholve/README.md#options)

> ## Options
>
> `resholve.mkDerivation` maps Nix types/idioms into the flags and environment variables
> that the `resholve` CLI expects. Here's an overview:
>
> | Option | Type | Containing |
> |--------|------|------------|
> | … | … | … |
> | inputs | `<packages>` | Packages to resolve external dependencies from.

That quote and the code examples made me assume that I was only allowed to put packages in the `inputs` list. If I had known that I could put paths to directories that contain executables, then I would have probably done that instead of trying to put an absolute store path into the script.
