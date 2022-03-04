From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: check cargoSha256 in update script
Date: Fri, 04 Mar 2022 20:50:57 +0000
Message-ID: <162815.rc819908975@nixpkgs.nixlore.dev>
In-Reply-To: <162815.patch.1b2c2c0219c8@nixpkgs.nixlore.dev>
References: <162815@nixpkgs.nixlore.dev> <162815.patch.1b2c2c0219c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162815#discussion_r819908975
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -84,9 +89,21 @@ def generate_nix(self, plugins: List[Tuple[pluginupdate.PluginDesc, pluginupdate
> [...]
> +                check=True,
> +                cwd=Path(__file__).parent / "../../../../../"
> +            )
> +        except subprocess.CalledProcessError:
> +            sys.exit(f"ERROR: Build of {nix_attr} failed!")
>  
>  def main():
> +    check_rust_plugins()

Currently this is the first function called, but that's only for fast testing since running the actual plugin update takes a long time. If the general idea here is accepted I'd move it to after `pluginupdate.update_plugins(editor, args)`.
