From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Sat, 04 Mar 2023 03:45:21 +0000
Message-ID: <218300.rc1125282482@nixpkgs.nixlore.dev>
In-Reply-To: <218300.patch.c4c109f8215e@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev> <218300.patch.c4c109f8215e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#discussion_r1125282482
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wmenu/default.nix b/pkgs/applications/misc/wmenu/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchFromSourcehut {
> +    owner = "~adnano";
> +    repo = "wmenu";
> +    rev = version;
> +    hash = "sha256-mS4qgf2sjgswasZXsmnbIWlqVv+Murvx1/ob0G3xsws=";
> +  };
> +

I tried applying patch from upstream master branch like so

```patch
+  patches = [
+    (fetchpatch {
+      url = "https://git.sr.ht/~adnano/wmenu/commit/ba10072cdec9b0d4b51bcf305ff27dcf3003ae42.patch";
+      hash = "sha256-XF7xmEnsKlExMJQ5iS7wQG9Ja6ocrR0YvQuWFfByKVA=";
+    })
+  ];
+

```

and it still crashes for me

```
./result/bin/wmenu 
wmenu: ../main.c:1020: menu_init: Assertion `state->layer_shell != NULL' failed.
Aborted (core dumped)

```
