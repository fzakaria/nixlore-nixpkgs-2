From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: discourse
Date: Fri, 18 Aug 2023 07:57:43 +0000
Message-ID: <249901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249901
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build discourse
2. `NIXPKGS_ALLOW_INSECURE=1 nix build --impure nixpkgs#discourse`

### Build log
```
error: builder for '/nix/store/wycsqf2smqq19q7gjdsbflk5bgii2rx1-ruby3.2.2-sass-embedded-1.62.0.drv' failed with exit code 1;                                                                     
       last 10 log lines:                                                                                                                                                                        
       > /nix/store/qdpj4g1cjc8chqdwkngckfq6nhwmja4n-ruby3.2.2-sass-embedded-1.62.0/lib/ruby/gems/3.2.0/gems/sass-embedded-1.62.0/ext/sass/Rakefile:21:in `fetch'                                
       > /nix/store/qdpj4g1cjc8chqdwkngckfq6nhwmja4n-ruby3.2.2-sass-embedded-1.62.0/lib/ruby/gems/3.2.0/gems/sass-embedded-1.62.0/ext/sass/Rakefile:21:in `block in <top (required)>'            
       > /nix/store/nr2cs0fw8vlfzchci2ms0hb6srx3hvi9-ruby3.2.2-rake-13.0.6/lib/ruby/gems/3.2.0/gems/rake-13.0.6/exe/rake:27:in `<main>'                                                          
       > Tasks: TOP => default => install => embedded.rb => sass_embedded                                                                                                                        
       > (See full trace by running task with --trace)                                                                                                                                           
       >                                                                                                                                                                                         
       > rake failed, exit code 1                                                                                                                                                                
       >                                                                                                                                                                                         
       > Gem files will remain installed in /nix/store/qdpj4g1cjc8chqdwkngckfq6nhwmja4n-ruby3.2.2-sass-embedded-1.62.0/lib/ruby/gems/3.2.0/gems/sass-embedded-1.62.0 for inspection.             
       > Results logged to /nix/store/qdpj4g1cjc8chqdwkngckfq6nhwmja4n-ruby3.2.2-sass-embedded-1.62.0/lib/ruby/gems/3.2.0/extensions/x86_64-linux/3.2.0/sass-embedded-1.62.0/gem_make.out        
       For full logs, run 'nix log /nix/store/wycsqf2smqq19q7gjdsbflk5bgii2rx1-ruby3.2.2-sass-embedded-1.62.0.drv'.                                                                              
error: 1 dependencies of derivation '/nix/store/7blbl86337qacac9ll75hw7ddg2za2zv-discourse-ruby-env-3.1.0.beta4.drv' failed to build                                                             
error: 1 dependencies of derivation '/nix/store/llsyin7v340acxi6hv2dqr2fgkkf7fms-discourse-3.1.0.beta4.drv' failed to build            
```
### Additional context
gem_make.out
```
current directory: /nix/store/qdpj4g1cjc8chqdwkngckfq6nhwmja4n-ruby3.2.2-sass-embedded-1.62.0/lib/ruby/gems/3.2.0/gems/sass-embedded-1.62.0/ext/sass                                             
/nix/store/cd6pq2f6hb40bv55yd9bzmz0b6gmmc6n-ruby-3.2.2/bin/ruby -rrubygems /nix/store/nr2cs0fw8vlfzchci2ms0hb6srx3hvi9-ruby3.2.2-rake-13.0.6/lib/ruby/gems/3.2.0/gems/rake-13.0.6/exe/rake RUBYAR
CHDIR\=/nix/store/qdpj4g1cjc8chqdwkngckfq6nhwmja4n-ruby3.2.2-sass-embedded-1.62.0/lib/ruby/gems/3.2.0/extensions/x86_64-linux/3.2.0/sass-embedded-1.62.0 RUBYLIBDIR\=/nix/store/qdpj4g1cjc8chqdwk
ngckfq6nhwmja4n-ruby3.2.2-sass-embedded-1.62.0/lib/ruby/gems/3.2.0/extensions/x86_64-linux/3.2.0/sass-embedded-1.62.0                                                                            
rake aborted!                                                                                                                                                                                    
KeyError: key not found: "SASS_EMBEDDED"                                                                                                                                                         
/nix/store/qdpj4g1cjc8chqdwkngckfq6nhwmja4n-ruby3.2.2-sass-embedded-1.62.0/lib/ruby/gems/3.2.0/gems/sass-embedded-1.62.0/ext/sass/Rakefile:21:in `fetch'                                         
/nix/store/qdpj4g1cjc8chqdwkngckfq6nhwmja4n-ruby3.2.2-sass-embedded-1.62.0/lib/ruby/gems/3.2.0/gems/sass-embedded-1.62.0/ext/sass/Rakefile:21:in `block in <top (required)>'                     
/nix/store/nr2cs0fw8vlfzchci2ms0hb6srx3hvi9-ruby3.2.2-rake-13.0.6/lib/ruby/gems/3.2.0/gems/rake-13.0.6/exe/rake:27:in `<main>'                                                                   
Tasks: TOP => default => install => embedded.rb => sass_embedded                                                                                                                                 
(See full trace by running task with --trace)                                                                                                                                                    
                                                                                                                                                                                                 
rake failed, exit code 1                                                                                                                                                                         
```
### Notify maintainers

@talyz

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45-gnu, NixOS, 23.11 (Tapir), 23.11.20230813.100a155`
 - multi-user?: `yes`

 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(null): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249901
