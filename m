From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordbook: init at unstable-2022-11-02
Date: Sat, 22 Oct 2022 17:50:30 +0000
Message-ID: <194581.rc1002545695@nixpkgs.nixlore.dev>
In-Reply-To: <194581.patch.242949ca5f47@nixpkgs.nixlore.dev>
References: <194581@nixpkgs.nixlore.dev> <194581.patch.242949ca5f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194581#discussion_r1002545695
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wordbook/default.nix b/pkgs/applications/misc/wordbook/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fushinari";
> +    repo = "Wordbook";
> +    rev = "f72d9e748b7e182649dc18cefe27f93cf674e4b3";
> +    hash = "sha256-ZL2ZgTezgH6wXxEgI2YAYOjX/DPb5irAAvyz7XGFl+U=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  nativeBuildInputs = [
    gobject-introspection
```

Seems to be a problems described in #56943, adding `gobject-introspection` to both `nativeBuildInputs` and `buildInputs` is a work around.
