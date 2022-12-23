From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libusb1 - enable build with examples
Date: Fri, 23 Dec 2022 10:18:24 +0000
Message-ID: <207381.c1363818126@nixpkgs.nixlore.dev>
In-Reply-To: <207381@nixpkgs.nixlore.dev>
References: <207381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207381#issuecomment-1363818126
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP - this is what i have so far, though will appriciate guideline/help

 ```
 ,withExamples ? true
```

```  
outputs = 
    [ "out" "dev" ] 
    ++ lib.optional withExamples "examples";
```
```
configureFlags =
    lib.optional (!enableUdev) "--disable-udev" 
    ++ lib.optional (withExamples) "--enable-examples-build"
```

```
postInstall = lib.optionalString withExamples ''
    mkdir -p $examples/bin
    cp examples/* $examples/bin
  '';
 ```
