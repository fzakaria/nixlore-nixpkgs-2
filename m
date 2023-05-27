From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: init at 2.23.0
Date: Sat, 27 May 2023 22:40:16 +0000
Message-ID: <234506.rc1208173954@nixpkgs.nixlore.dev>
In-Reply-To: <234506.rc1208159472@nixpkgs.nixlore.dev>
References: <234506@nixpkgs.nixlore.dev> <234506.rc1208159472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234506#discussion_r1208173954
X-GitHub-Login: nielsegberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +        repo = "filebrowser";
> +        rev = "v${version}";
> +        sha256 = "sha256-xhBIJcEtxDdMXSgQtLAV0UWzPtrvKEil0WV76K5ycBc=";
> +    } + "/frontend";
> +
> +    npmDepsHash = "sha256-acNIMKHc4q7eiFLPBtKZBNweEsrt+//0VR6dqwXHTvA=";
> +
> +    NODE_OPTIONS = "--openssl-legacy-provider";

I bumped it with:

```
  frontend = buildNpmPackage.override { nodejs = nodejs_20; } rec {
    pname = "filebrowser-frontend";
```

But the error remains the same:

```
    at FSReqCallback.oncomplete (node:fs:188:23) {
  opensslErrorStack: [ 'error:03000086:digital envelope routines::initialization error' ],
  library: 'digital envelope routines',
  reason: 'unsupported',
  code: 'ERR_OSSL_EVP_UNSUPPORTED'
}

Node.js v20.2.0

ERROR: `npm build` failed
```
