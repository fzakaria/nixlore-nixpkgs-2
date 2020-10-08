From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Thu, 08 Oct 2020 18:30:32 +0000
Message-ID: <97407.c705747399@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-705747399
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vcunat , that could definitely speed things up. But I think I should leave out the 8.10.2-Binary in the PR, since it seems to both need the rpath changes and then hit another bug with numactl that stops it from linking in its test compile:

```
--- /nix/store/246f3ck0xyqgqfvh40xldwkzyyy9nd3j-ghc-8.10.2-binary/lib/ghc-8.10.2/package.conf.d/rts.conf	2020-10-08 18:04:13.283704009 +0200
+++ ../package.conf.d/rts.conf	2020-10-08 20:04:58.236551311 +0200
@@ -8,6 +8,7 @@
 exposed:         True
 library-dirs:
     /nix/store/246f3ck0xyqgqfvh40xldwkzyyy9nd3j-ghc-8.10.2-binary/lib/ghc-8.10.2/rts
+    /nix/store/mbjw9pn84prb50md4cjqbclhi6m1i8c5-numactl-2.0.13/lib/
 
 hs-libraries:    HSrts Cffi
 extra-libraries: m rt dl numa pthread
```

then it needs to rebuild the cache:
`ghc-pkg update rts.conf`

since the 8.6.5 is used for the default ghc's bootstrap, I don't think its good to hold it up for that?
