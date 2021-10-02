From: "alx-alexpark" <alx-alexpark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PACKAGE REQUEST] Sharenix
Date: Sat, 02 Oct 2021 17:32:03 +0000
Message-ID: <139894.c932789309@nixpkgs.nixlore.dev>
In-Reply-To: <139894@nixpkgs.nixlore.dev>
References: <139894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139894#issuecomment-932789309
X-GitHub-Login: alx-alexpark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes 
```
{ stdenv
, fetchurl
, autoPatchelfHook
# , libgtk-x11                 
# , libgdk-x11                          
# , libpangocairo                
# , libatk                            
# , libcairo                         
# , libgdk_pixbuf                    
# , libgio                          
# , libpangoft                      
# , libpango                         
# , libgobject                       
# , libglib   
# , libfontconfig
# , libfreetype  
# , libgthread  
}:

stdenv.mkDerivation {
  name = "sharenix";
  src = fetchurl {
    url = "https://github.com/Francesco149/sharenix/releases/download/0.12.0a/sharenix-x86_64.tar.xz";
    sha256 = "c238bc06cd85d174b57c00c02f574902aead98a162fafb24bfbaaaac3058fd13";
  };

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  autoPatchelfIgnoreMissingDeps = true;

  buildInputs = [
    # libgtk-x11
    # libgdk-x11
    # libpangocairo  
    # libatk
    # libcairo
    # libgdk_pixbuf
    # libgio
    # libpangoft
    # libpango
    # libgobject
    # libglib
    # libfontconfig
    # libfreetype
    # libgthread
  ];

  sourceRoot = "sharenix-x86_64";

  installPhase = ''
    install -m755 -D sharenix $out/bin/sharenix
    install -m755 -D src/sharenix-section $out/bin/sharenix-section
    install -m755 -D src/sharenix-window $out/bin/sharenix-window
  '';



}
```

Made some changes, but whenever i uncomment those dependencies at the top this happens
![image](https://user-images.githubusercontent.com/63802868/135726648-6353e5cf-b913-4bdb-a69a-ba49af3655d1.png)
