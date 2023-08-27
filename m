From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-console: expose as a tool for launching kernels
Date: Sun, 27 Aug 2023 18:22:08 +0000
Message-ID: <245340.rc1306704028@nixpkgs.nixlore.dev>
In-Reply-To: <245340.patch.0342a5194b62@nixpkgs.nixlore.dev>
References: <245340@nixpkgs.nixlore.dev> <245340.patch.0342a5194b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245340#discussion_r1306704028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/default.nix b/pkgs/applications/editors/jupyter-kernels/iruby/default.nix
> @@ -2,16 +2,41 @@
> [...]
> +# nix run --impure --expr 'with import <nixpkgs> {}; jupyter.override { definitions = { iruby = iruby.definition; }; }'
> +
> +let
> +  app = bundlerApp {
> +    pname = "iruby";
> +    gemdir = ./.;
> +    exes = [ "iruby" ];
> +

```suggestion

  passthru = {
    definition = {
      displayName = "IRuby";
      argv = [
        "${self}/bin/iruby"
        "kernel"
        "{connection_file}"
      ];
      language = "ruby";
      logo32 = null;
      logo64 = null;
    };
  };

```
