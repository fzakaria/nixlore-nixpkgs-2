From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-sdk-cpp: nix copy --to s3 is not working with aws-sdk-cpp 1.9.121
Date: Mon, 18 Oct 2021 17:10:31 +0000
Message-ID: <142107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142107
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I update nix I can't copy to our binay cache anymore. All I get is

```
error: don't know how to open Nix store 's3://my-cache'
```

I bisected nixpkgs and found that the bug was introduced by abbb7c6e60b60f2a516b8a69c45c5b8bb415cc0f.

### Steps To Reproduce
Run

```
$ nix shell github:NixOS/nixpkgs?rev=abbb7c6e60b60f2a516b8a69c45c5b8bb415cc0f#nix --command nix copy --to 's3://my-cache' 
error: don't know how to open Nix store 's3://my-cache'
```

The parent commit works:

```
$ nix shell github:NixOS/nixpkgs?rev=4786f9e8453cf5a632a91c14a1940ad5029735a7#nix --command nix copy --to 's3://my-cache' 
error: AWS error fetching 'nix-cache-info': Unable to parse ExceptionName: PermanentRedirect Message: The bucket you are attempting to access must be addressed using the specified endpoint. Please send all future requests to this endpoint.
```

This error here is fine because our cache has a different name of course.

### Notify maintainers
@eelco @orivej

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(root): `"nixos-20.09.4038.d90df566caf"`
 - channels(neosimsim): `"nixpkgs-21.05pre289536.c58b97674b1"`
 - nixpkgs: `/home/neosimsim/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142107
