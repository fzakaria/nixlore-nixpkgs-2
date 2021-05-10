From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup: fix building cpp applications after recent glib update
Date: Mon, 10 May 2021 15:49:37 +0000
Message-ID: <122451.c836867597@nixpkgs.nixlore.dev>
In-Reply-To: <122451@nixpkgs.nixlore.dev>
References: <122451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122451#issuecomment-836867597
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if there are any applications affected by this in nixpkgs, the error I was getting looks something like
```
In file included from /nix/store/7nmhbari9rzmr6q1lwiv4y5jak2fa998-glib-2.68.1-dev/include/glib-2.0/glib/gatomic.h:31,           
                 from /nix/store/7nmhbari9rzmr6q1lwiv4y5jak2fa998-glib-2.68.1-dev/include/glib-2.0/glib/gthread.h:32,              
                 from /nix/store/7nmhbari9rzmr6q1lwiv4y5jak2fa998-glib-2.68.1-dev/include/glib-2.0/glib/gasyncqueue.h:32,  
                 from /nix/store/7nmhbari9rzmr6q1lwiv4y5jak2fa998-glib-2.68.1-dev/include/glib-2.0/glib.h:32,   
                 from /nix/store/7nmhbari9rzmr6q1lwiv4y5jak2fa998-glib-2.68.1-dev/include/glib-2.0/gobject/gbinding.h:28,   
                 from /nix/store/7nmhbari9rzmr6q1lwiv4y5jak2fa998-glib-2.68.1-dev/include/glib-2.0/glib-object.h:22,                                                                  
                 from /nix/store/7nmhbari9rzmr6q1lwiv4y5jak2fa998-glib-2.68.1-dev/include/glib-2.0/gio/gioenums.h:28,                                                                 
                 from /nix/store/7nmhbari9rzmr6q1lwiv4y5jak2fa998-glib-2.68.1-dev/include/glib-2.0/gio/giotypes.h:28,
                 from /nix/store/7nmhbari9rzmr6q1lwiv4y5jak2fa998-glib-2.68.1-dev/include/glib-2.0/gio/gio.h:26,                               
                 from /nix/store/b5pn5jnlqbjh3h8gc8flgf2lpk8rrxz6-libsoup-2.72.0-dev/include/libsoup-2.4/libsoup/soup-types.h:9,                                                      
                 from /nix/store/b5pn5jnlqbjh3h8gc8flgf2lpk8rrxz6-libsoup-2.72.0-dev/include/libsoup-2.4/libsoup/soup-address.h:11,                                                   
                 from /nix/store/b5pn5jnlqbjh3h8gc8flgf2lpk8rrxz6-libsoup-2.72.0-dev/include/libsoup-2.4/libsoup/soup.h:15,
                 from /build/kms-elements-source-6.16.0/src/server/implementation/HttpServer/KmsHttpPost.cpp:18:     
/nix/store/q8rv03yvqsfipnxwyj0sb6lqs50y5b3q-gcc-10.2.0/include/c++/10.2.0/type_traits:2930:3: error: template with C linkage
 2930 |   template<typename _Fn, typename... _Args>                                                                                                                                   
      |   ^~~~~~~~                                                                                                                                                                    
In file included from /build/kms-elements-source-6.16.0/src/server/implementation/HttpServer/KmsHttpPost.cpp:18:    
/nix/store/b5pn5jnlqbjh3h8gc8flgf2lpk8rrxz6-libsoup-2.72.0-dev/include/libsoup-2.4/libsoup/soup.h:10:1: note: 'extern "C"' linkage started here
   10 | extern "C" {                                                                                                                                                                  
      | ^~~~~~~~~~                                                                                                                                                                    
```
but `kms-filters` and `kms-elements` aren't in nixpkgs.

Edit: `inkscape` seems to build just fine without this? I don't know anything about C++ (templating)...
