From: "lukasngl" <lukasngl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packDir still can't build with 2 variations of the same plugin
Date: Mon, 31 Oct 2022 11:01:40 +0000
Message-ID: <196145.c1296924104@nixpkgs.nixlore.dev>
In-Reply-To: <196145@nixpkgs.nixlore.dev>
References: <196145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196145#issuecomment-1296924104
X-GitHub-Login: lukasngl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Not related to the `vimUtils.packDir` issue generally, but to the specific instance you described;
I had the same issue for my neovim config and solved it by overriding `name` and `pname` as seen below,
although only overriding `pname` might be sufficient.

```nix
      plugin = (nvim-treesitter.withPlugins (
          plugins: with plugins; [
            tree-sitter-bash
            tree-sitter-c
          ]
        )).overrideAttrs
        (prev: {
          name = "${prev.name}-withPlugins";
          pname = "${prev.pname}-withPlugins";
        });
```

Consequently, shouldn't we just change `nvim-treesitter.withPlugins` function to override the `pname` attribute by default?

```diff
--- a/pkgs/applications/editors/vim/plugins/overrides.nix                                                                                              
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix                                                                                              
@@ -659,6 +659,8 @@ self: super: {                                                                                                                     
   nvim-treesitter = super.nvim-treesitter.overrideAttrs (old: {                                                                                       
     passthru.withPlugins =                                                                                                                            
       grammarFn: self.nvim-treesitter.overrideAttrs (_: {                                                                                             
+        pname = "${old.pname}-withPlugins";                                                                                                           
+        name = "${old.name}-withPlugins";                                                                                                             
         postPatch =                                                                                                                                   
           let                                                                                                                                         
             grammars = tree-sitter.withPlugins grammarFn;  
```
