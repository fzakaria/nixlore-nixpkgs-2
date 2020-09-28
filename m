From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.neovim: init
Date: Mon, 28 Sep 2020 17:03:45 +0000
Message-ID: <98506.rc496103510@nixpkgs.nixlore.dev>
In-Reply-To: <98506.patch.76cecfeda0eb@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev> <98506.patch.76cecfeda0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506#discussion_r496103510
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -0,0 +1,165 @@
> [...]
> +              # manually loadable by calling `:packadd $plugin-name`
> +              opt = [ ];
> +            };
> +          };
> +      '';
> +      description = ''
> +        Generate your init file from your list of plugins and custom commands.
> +        Neovim will then be wrapped to load <command>nvim -u /nix/store/<hash>-vimrc</command>

```
building '/nix/store/f49frvgmnk7j528awy3z45p36rc3rhcl-options-docbook.xml.drv'...
intermediate.xml:8247: parser error : Opening and ending tag mismatch: hash line 8247 and command
m will then be wrapped to load <command>nvim -u /nix/store/<hash>-vimrc</command
                                                                               ^
intermediate.xml:8248: parser error : Opening and ending tag mismatch: command line 8247 and para
</para></nixos:option-description><para><emphasis>Type:</emphasis> attribute set
       ^
intermediate.xml:8248: parser error : Opening and ending tag mismatch: para line 8247 and nixos:option-description
</para></nixos:option-description><para><emphasis>Type:</emphasis> attribute set
                                  ^
intermediate.xml:8267: parser error : Opening and ending tag mismatch: option-description line 8247 and listitem
            </filename></member></simplelist></listitem></varlistentry><varliste
                                                        ^
intermediate.xml:8267: parser error : Opening and ending tag mismatch: listitem line 8247 and varlistentry
            </filename></member></simplelist></listitem></varlistentry><varliste
                                                                       ^
intermediate.xml:75124: parser error : Opening and ending tag mismatch: varlistentry line 8247 and variablelist
      </filename></member></simplelist></listitem></varlistentry></variablelist>
                                                                               ^
intermediate.xml:75124: parser error : Opening and ending tag mismatch: variablelist line 8247 and appendix
lename></member></simplelist></listitem></varlistentry></variablelist></appendix
                                                                               ^
intermediate.xml:75126: parser error : EndTag: '</' not found

^
unable to parse intermediate.xml
```
This will probably block the `unstable-small` channel.
