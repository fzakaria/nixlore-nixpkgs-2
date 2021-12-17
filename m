From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 7.3.1 -> 7.3.2
Date: Fri, 17 Dec 2021 18:11:38 +0000
Message-ID: <150866.c996921182@nixpkgs.nixlore.dev>
In-Reply-To: <150866@nixpkgs.nixlore.dev>
References: <150866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150866#issuecomment-996921182
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting point to fix `pdftk` is:

```
A problem occurred configuring root project 'pdftk'.
> Could not resolve all files for configuration ':classpath'.
   > Could not find org.apache.logging.log4j:log4j-core:2.16.0.
     Searched in the following locations:
       - file:/nix/store/q8bqws0qadicb1w14vhf2c2rigknw8l8-pdftk-deps-3.2.1/org/apache/logging/log4j/log4j-core/2.16.0/log4j-core-2.16.0.pom
     If the artifact you are trying to retrieve can be found in the repository but without metadata in 'Maven POM' format, you need to adjust the 'metadataSources { ... }' of the repository declaration.
     Required by:
         project :
   > Could not find org.apache.logging.log4j:log4j-core:2.16.0.
     Searched in the following locations:
       - file:/nix/store/q8bqws0qadicb1w14vhf2c2rigknw8l8-pdftk-deps-3.2.1/org/apache/logging/log4j/log4j-core/2.16.0/log4j-core-2.16.0.pom
     If the artifact you are trying to retrieve can be found in the repository but without metadata in 'Maven POM' format, you need to adjust the 'metadataSources { ... }' of the repository declaration.
     Required by:
         project : > com.github.johnrengelman.shadow:com.github.johnrengelman.shadow.gradle.plugin:5.2.0 > com.github.jengelman.gradle.plugins:shadow:5.2.0
```

I can work on this tomorrow afternoon CET. If that's too late, consider reverting.
