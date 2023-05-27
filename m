From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: init at 2.23.0
Date: Sat, 27 May 2023 22:27:38 +0000
Message-ID: <234506.rc1208166809@nixpkgs.nixlore.dev>
In-Reply-To: <234506.rc1208159472@nixpkgs.nixlore.dev>
References: <234506@nixpkgs.nixlore.dev> <234506.rc1208159472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234506#discussion_r1208166809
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

it's using Node.js v18.16.0, and I don't know why, I only know my build fails without it:

```
    at FSReqCallback.oncomplete (node:fs:198:23) {
  opensslErrorStack: [ 'error:03000086:digital envelope routines::initialization error' ],
  library: 'digital envelope routines',
  reason: 'unsupported',
  code: 'ERR_OSSL_EVP_UNSUPPORTED'
}

Node.js v18.16.0

ERROR: `npm build` failed
```
