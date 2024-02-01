From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Thu, 01 Feb 2024 02:00:48 +0000
Message-ID: <254790.c1920352519@nixpkgs.nixlore.dev>
In-Reply-To: <254790@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#issuecomment-1920352519
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus
I have been using this for a personal project and it works amazingly well! so thanks!
I have found one case where it behaves mysteriously.

I have a module called `newEnvironment`. It has two options, `begin` and `end` which are type `str` and have no default value. In the `config` I handle them like so.
```nix
lib.flatten
[
  ''\newenvironment{${cfg.name}}''
  "{% begin"
  (lib.optional (options.begin.isDefined) cfg.begin)
  "}%"
  "{% end"
  (lib.optional (options.end.isDefined) cfg.end)
  "}%"
]
```
So if they are undefined, I get back an empty list which gets removed via `flatten`. This is the behavior I want, and I have test verifying this works. I can set `begin` or `end` or both or neither and the modules evaluates as expected.

However, if I import this as a tagged submodule into another modules (in my case the module is called `templates`), I have to set both `begin` and `end` or else it fails to evaluate. I get errors like this. Full trace below.
```shell
error: The option `test.templates.basic.content.blockquote.end` is used but not defined.
```
  Full Trace```shell
warning: Git tree '/home/bakerdn/dev/djacu/nixcv' is dirty                                                                                                                        
error:                                                                                                                                                                            
       … while calling 'g'                                                                                                                                                        

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/attrsets.nix:715:19:                                                                                           

          714|           g =                                                                                                                                                      
          715|             name: value:                                                                                                                                           
             |                   ^                                                                                                                                                
          716|             if isAttrs value && cond value                                                                                                                         

       … from call site                                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/attrsets.nix:718:20:                                                                                           

          717|               then recurse (path ++ [name]) value                                                                                                                  
          718|               else f (path ++ [name]) value;                                                                                                                       
             |                    ^                                                                                                                                               
          719|         in mapAttrs g;                                                                                                                                             

       … while calling anonymous lambda                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/modules.nix:242:72:                                                                                            

          241|           # For definitions that have an associated option                                                                                                         
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;                                                                        
             |                                                                        ^                                                                                           
          243|                                                                                                                                                                    

       … while evaluating the option `test.templates.basic._out.latex':                                                                                                           

       … while calling anonymous lambda                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/modules.nix:824:28:                                                                                            

          823|         # Process mkMerge and mkIf properties.                                                                                                                     
          824|         defs' = concatMap (m:                                                                                                                                      
             |                            ^                                                                                                                                       
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))                                                                                                                                                                                 

       … while evaluating definitions from `/nix/store/z90fx0q5zl0gyisyw7bpcbbvvllff8bs-source/modules/templates/templates.nix':                                                  

       … from call site                                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/modules.nix:825:137:                                                                                           

          824|         defs' = concatMap (m:                                                                                                                                      
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))                                                                                                                                                                                 
             |                                                                                                                                         ^                          
          826|         ) defs;                                                                                                                                                    

       … while calling 'dischargeProperties'                                                                                                                                      

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/modules.nix:896:25:                                                                                            

          895|   */                                                                                                                                                               
          896|   dischargeProperties = def:                                                                                                                                       
             |                         ^                                                                                                                                          
          897|     if def._type or "" == "merge" then                                                                                                                             

       … from call site                                                                                                                                                           

         at /nix/store/z90fx0q5zl0gyisyw7bpcbbvvllff8bs-source/modules/templates/templates.nix:34:10:                                                                             

           33|         "\n\n"                                                                                                                                                     
           34|         (cfg.outOrdered "latex");                                                                                                                                  
             |          ^                                                                                                                                                         
           35|     };                                                                                                                                                             

       … while calling 'outOrdered'                                                                                                                                               

         at /nix/store/z90fx0q5zl0gyisyw7bpcbbvvllff8bs-source/modules/components/orderedTaggedContent.nix:53:18:                                                                 

           52|         );                                                                                                                                                         
           53|     outOrdered = out:                                                                                                                                              
             |                  ^                                                                                                                                                 
           54|       lib.flatten (                                                                                                                                                

       … from call site                                                                                                                                                           

         at /nix/store/z90fx0q5zl0gyisyw7bpcbbvvllff8bs-source/modules/components/orderedTaggedContent.nix:54:7:                                                                  

           53|     outOrdered = out:                                                                                                                                              
           54|       lib.flatten (                                                                                                                                                
             |       ^                                                                                                                                                            
           55|         builtins.map                                                                                                                                               

       … while calling 'flatten'                                                                                                                                                  

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/lists.nix:186:13:                                                                                              

          185|   */                                                                                                                                                               
          186|   flatten = x:                                                                                                                                                     
             |             ^                                                                                                                                                      
          187|     if isList x                                                                                                                                                    

       … while calling anonymous lambda                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/lists.nix:188:21:                                                                                              

          187|     if isList x                                                                                                                                                    
          188|     then concatMap (y: flatten y) x                                                                                                                                
             |                     ^                                                                                                                                              
          189|     else [x];                                                                                                                                                      

       … from call site                                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/lists.nix:188:24:                                                                                              

          187|     if isList x                                                                                                                                                    
          188|     then concatMap (y: flatten y) x                                                                                                                                
             |                        ^                                                                                                                                           
          189|     else [x];                                                                                                                                                      

       … while calling 'flatten'                                                                                                                                                  

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/lists.nix:186:13:                                                                                              

          185|   */                                                                                                                                                               
          186|   flatten = x:                                                                                                                                                     
             |             ^                                                                                                                                                      
          187|     if isList x                                                                                                                                                    

       … while calling anonymous lambda                                                                                                                                           

         at /nix/store/z90fx0q5zl0gyisyw7bpcbbvvllff8bs-source/modules/components/orderedTaggedContent.nix:56:10:                                                                 

           55|         builtins.map                                                                                                                                               
           56|         (x: x._out.${out})                                                                                                                                         
             |          ^                                                                                                                                                         
           57|         cfg.contentsOrdered                                                                                                                                        

       … while calling anonymous lambda                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/types.nix:527:14:                                                                                              

          526|       merge = loc: defs:                                                                                                                                           
          527|         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:                                                                                       
             |              ^                                                                                                                                                     
          528|           imap1 (m: def':                                                                                                                                          

       … from call site                                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/modules.nix:846:59:                                                                                            

          845|       if isDefined then                                                                                                                                            
          846|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal                                                                                 
             |                                                           ^                                                                                                        
          847|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;                                                                                      

       … while calling 'merge'                                                                                                                                                    

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/types.nix:556:20:                                                                                              

          555|       check = isAttrs;                                                                                                                                             
          556|       merge = loc: defs:                                                                                                                                           
             |                    ^                                                                                                                                               
          557|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:                                                                         

       … from call site                                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/types.nix:557:35:                                                                                              

          556|       merge = loc: defs:                                                                                                                                           
          557|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:                                                                         
             |                                   ^                                                                                                                                
          558|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue                                                                                         

       … while calling 'filterAttrs'                                                                                                                                              

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/attrsets.nix:395:5:                                                                                            

          394|     # The attribute set to filter                                                                                                                                  
          395|     set:                                                                                                                                                           
             |     ^                                                                                                                                                              
          396|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));                                  

       … while calling anonymous lambda                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/attrsets.nix:396:29:                                                                                           

          395|     set:                                                                                                                                                           
          396|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));                                  
             |                             ^                                                                                                                                      
          397|                                                                                                                                                                    

       … from call site                                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/attrsets.nix:396:62:                                                                                           

          395|     set:                                                                                                                                                           
          396|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));                                  
             |                                                              ^                                                                                                     
          397|                                                                                                                                                                    

       … while calling anonymous lambda                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/types.nix:557:51:                                                                                              

          556|       merge = loc: defs:                                                                                                                                           
          557|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:                                                                         
             |                                                   ^                                                                                                                
          558|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue                                                                                         

       … while calling anonymous lambda                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/types.nix:557:86:                                                                                              

          556|       merge = loc: defs:                                                                                                                                           
          557|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:                                                                         
             |                                                                                      ^                                                                             
          558|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue                                                                                         

       … while calling anonymous lambda                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/modules.nix:824:28:                                                                                            

          823|         # Process mkMerge and mkIf properties.                                                                                                                     
          824|         defs' = concatMap (m:                                                                                                                                      
             |                            ^                                                                                                                                       
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))                                                                                                                                                                                 

       … while evaluating definitions from `/nix/store/z90fx0q5zl0gyisyw7bpcbbvvllff8bs-source/modules/templates/templates.nix':                                                  

       … from call site                                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/modules.nix:825:137:                                                                                           

          824|         defs' = concatMap (m:                                                                                                                                      
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))                                                                                                                                                                                 
             |                                                                                                                                         ^                          
          826|         ) defs;                                                                                                                                                    

       … while calling 'dischargeProperties'                                                                                                                                      

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/modules.nix:896:25:                                                                                            

          895|   */                                                                                                                                                               
          896|   dischargeProperties = def:                                                                                                                                       
             |                         ^                                                                                                                                          
          897|     if def._type or "" == "merge" then                                                                                                                             

       … while calling 'g'                                                                                                                                                        

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/attrsets.nix:715:19:                                                                                           

          714|           g =                                                                                                                                                      
          715|             name: value:                                                                                                                                           
             |                   ^                                                                                                                                                
          716|             if isAttrs value && cond value                                                                                                                         

       … from call site                                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/attrsets.nix:718:20:                                                                                           

          717|               then recurse (path ++ [name]) value                                                                                                                  
          718|               else f (path ++ [name]) value;                                                                                                                       
             |                    ^                                                                                                                                               
          719|         in mapAttrs g;                                                                                                                                             

       … while calling anonymous lambda                                                                                                                                           

         at /nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source/lib/modules.nix:242:72:                                                                                            

          241|           # For definitions that have an associated option                                                                                                         
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;                                                                        
             |                                                                        ^                                                                                           
          243|                                                                                                                                                                    

       … while evaluating the option `test.templates.basic.content.blockquote.end':                                                                                               

       error: The option `test.templates.basic.content.blockquote.end' is used but not defined.     
  ```
