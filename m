From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 13 Jun 2023 16:18:59 +0000
Message-ID: <225401.c1589631247@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1589631247
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i build `kbin-core` without anything extra, I will hit the following error:

```
> running tests
> Executing composerInstallCheckHook
> ./composer.json is valid for simple usage with Composer but has
> strict errors that make it unable to be published as a package
> See https://getcomposer.org/doc/04-schema.md for details on the schema
> # Publish errors
> - name : The property name is required
> - description : The property description is required
> # General warnings
> - require.composer/package-versions-deprecated : exact version constraints (1.11.99.5) should be avoided if the package follows semantic versioning
```

Following the link https://getcomposer.org/doc/04-schema.md it describes `name` and `description` only as required for "published packages (libraries)". However kbin's compose.json defines its type as `"type": "project"` instead of a library.

I am primarily asking for clarification if this is expected behavior when its not required for the type which composer.json describes itself as. The issue is rather easily fixed by adding a `"name"` and `"description"` tags to the json file with a patch.
