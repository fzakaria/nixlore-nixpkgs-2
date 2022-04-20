From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulseaudio: enable advanced bluetooth codecs
Date: Wed, 20 Apr 2022 23:47:55 +0000
Message-ID: <168012.rc854656202@nixpkgs.nixlore.dev>
In-Reply-To: <168012.patch.9823f36c0c2a@nixpkgs.nixlore.dev>
References: <168012@nixpkgs.nixlore.dev> <168012.patch.9823f36c0c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168012#discussion_r854656202
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -80,3 +80,8 @@ trim_trailing_whitespace = unset
>  
>  [pkgs/tools/misc/timidity/timidity.cfg]
>  trim_trailing_whitespace = unset
> +
> +# trailing whitespace is an actual syntax element of classic Markdown/
> +# CommonMark to enforce a line break
> +[nixos/doc/**.md]

I assume this is also relevant for `md` outside `nixos/doc`?

```diff
diff --git a/.editorconfig b/.editorconfig
index 17f92c50d16..3c7962ab4d8 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -55,6 +55,11 @@ trim_trailing_whitespace = unset
 [*.lock]
 indent_size = unset
 
+# trailing whitespace is an actual syntax element of classic Markdown/
+# CommonMark to enforce a line break
+[*.md]
+trim_trailing_whitespace = unset
+
 [eggs.nix]
 trim_trailing_whitespace = unset
 
```
Please also move it above the individual file exclusions.
